From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Detect ELF ABI version for bpf build on powerpc64
Date: Tue, 29 Jul 2025 13:46:50 +0000
Message-ID: <426919.c3132614762@nixpkgs.nixlore.dev>
In-Reply-To: <426919@nixpkgs.nixlore.dev>
References: <426919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426919#issuecomment-3132614762
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...]clang --version` failed with status 1

Can you give the errors that running this command interactively is causing? I imagine this is likely Clang not recognising the explicit ABI part of the target triplet and erroring out when it tries to interpret the value as something different. Try applying https://github.com/NixOS/nixpkgs/pull/297425 if that's the case.
