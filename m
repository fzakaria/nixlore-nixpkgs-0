From: "LouisJalouzot" <LouisJalouzot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foldersync-desktop: init at 2.8.5
Date: Sat, 17 Jan 2026 17:59:08 +0000
Message-ID: <475273.c3764163329@nixpkgs.nixlore.dev>
In-Reply-To: <475273@nixpkgs.nixlore.dev>
References: <475273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475273#issuecomment-3764163329
X-GitHub-Login: LouisJalouzot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @GaetanLepage for testing the Darwin builds and suggesting the `finalAttrs` pattern refactoring!

I made the following changes:
- Added `unzip` to Darwin `nativeBuildInputs` to fix the unpacking issue
- Refactored to use the `finalAttrs` pattern with cleaner sources structure
- Each derivation now contains its own meta block

I could check that the build succeeds on all four platforms thanks to [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) (see results above).
Code is ready for re-review when convenient.

Thanks again @gaelj and @GaetanLepage for your time!
