From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: auto-patchelf
Date: Tue, 12 May 2026 16:25:46 +0000
Message-ID: <519275.c4432618032@nixpkgs.nixlore.dev>
In-Reply-To: <519275@nixpkgs.nixlore.dev>
References: <519275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519275#issuecomment-4432618032
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks more like a bug in `pyelftools` with the invalid offset seek for compressed sections. Maybe this requires an upstream issue report with the offending ELF file as reproducer. Skipping over the issue may fix the build, but does it produce a working binary with all functionality?
