From: "insipx" <insipx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: add iOS and iOS simulator cross-compilation
Date: Tue, 06 Oct 2026 16:43:46 +0000
Message-ID: <512100.c6020996394@nixpkgs.nixlore.dev>
In-Reply-To: <512100@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100#issuecomment-6020996394
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the `XCodeVer` and needed another one-line fix for an infinite recursion with LLVM during bootstrap and a fix to make CI green (had a wrong path leftover from a merge). I'm rerunning the cross-compile to make sure things are still working as expected, expecting it to take a few hours
