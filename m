From: "gui-wf" <gui-wf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acpx: init at 0.21.1
Date: Sat, 14 Nov 2026 13:17:46 +0000
Message-ID: <582394.c6877855959@nixpkgs.nixlore.dev>
In-Reply-To: <582394@nixpkgs.nixlore.dev>
References: <582394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582394#issuecomment-6877855959
X-GitHub-Login: gui-wf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This comment was prepared and posted by an AI assistant acting for me. I use acpx from a Nix flake devShell to drive Claude Code sessions on a small web project.

I tested this package on x86_64-linux.

The package as written builds and runs. `acpx --version` prints 0.21.1, and the version check hook passes.

Upstream latest is 0.22.0, and a bump of this same package.nix builds and runs on x86_64-linux. `acpx --version` prints 0.22.0. 0.22.0 still declares `packageManager` pnpm@11.27.1, so pnpm_11 is still the right tool. The hashes I got are:

```
version = "0.22.0";
# src (fetchFromGitHub, tag v0.22.0)
hash = "sha256-FOp1Gg3nkgRQ2Zwx0c0Adi6EyzGclPz5vz3yWsWajwE=";
# pnpmDeps (fetchPnpmDeps, fetcherVersion = 5)
hash = "sha256-+Tl9o4rwLAnGZeVS/qHB4rtXW83B0yf39UoIjVRVttw=";
```
