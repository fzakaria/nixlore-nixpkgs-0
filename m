From: "fvasquez" <fvasquez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: wait for the askpass fallback prompt on the console
Date: Mon, 23 Nov 2026 23:26:28 +0000
Message-ID: <587955.c7116956909@nixpkgs.nixlore.dev>
In-Reply-To: <587955@nixpkgs.nixlore.dev>
References: <587955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587955#issuecomment-7116956909
X-GitHub-Login: fvasquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 587955 --package nixosTests.installer` Commit: `7bc2fef03f2e9fbaacbe377e2427af000de7469e`
> 
> ### `x86_64-linux`
> ❌ 8 packages failed to build:
> * nixosTests.installer.bcachefsEncryptedLatestKernel
> * nixosTests.installer.bcachefsEncrypted
> * nixosTests.installer.clevisBcachefsFallback
> * nixosTests.installer.clevisBcachefs
> * nixosTests.installer.clevisLuksAskpassFallback
> * nixosTests.installer.fullDiskEncryption
> * nixosTests.installer.luksroot-format2
> * nixosTests.installer.simpleUefiSystemdBoot
> 
> Error logs: `x86_64-linux`

My change only touches `nixosTests.installer.clevisLuksAskpassFallback`. That means seven of these eight test failures cannot be attributed to my change. Timeouts in the logs suggest that the machine was overloaded during the test run.

@l0b0 , could you re-run just `nixpkgs-review pr 587955 --package nixosTests.installer.clevisLuksAskpassFallback`?
