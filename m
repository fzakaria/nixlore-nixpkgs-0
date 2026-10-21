From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsndfile: add patches for CVE-2024-50612, CVE-2026-37555
Date: Wed, 21 Oct 2026 09:44:03 +0000
Message-ID: <575364.c6312938759@nixpkgs.nixlore.dev>
In-Reply-To: <575364@nixpkgs.nixlore.dev>
References: <575364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575364#issuecomment-6312938759
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a easily reachable integer overflow in WAV file parsing. The patches that are pulled in are correct.
