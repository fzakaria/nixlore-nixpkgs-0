From: "conao3" <conao3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microkit: init at 2.3.1
Date: Sun, 18 Oct 2026 07:46:01 +0000
Message-ID: <559590.c6247284213@nixpkgs.nixlore.dev>
In-Reply-To: <559590@nixpkgs.nixlore.dev>
References: <559590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559590#issuecomment-6247284213
X-GitHub-Login: conao3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[claude] Updated per review:
- Added @wucke13 to `meta.maintainers`.
- Corrected `meta.license`. The SDK bundles the seL4 kernel (`board/*/*/elf/sel4.elf`, GPL-2.0-only) alongside BSD-2-Clause user-level code and headers and CC-BY-SA-4.0 documentation, so it is now `[ bsd2 cc-by-sa-40 gpl2Only ]`.
- Bumped to 2.3.1 and rebased onto current master.

Built on x86_64-linux and checked with nixfmt. I have not built on aarch64-linux.
