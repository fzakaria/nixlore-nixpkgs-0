From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.botan-low: Enable testcases again
Date: Sun, 04 Jan 2026 23:03:36 +0000
Message-ID: <472498.c3708507985@nixpkgs.nixlore.dev>
In-Reply-To: <472498@nixpkgs.nixlore.dev>
References: <472498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472498#issuecomment-3708507985
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What ARM64 processor is in the use on the aarch64-linux builder? ARMv8.5-A introduces FEAT_RNG, which is optional feature.

The "Not implemented" error is probably coming all the way from this function in Botan C++-library's C FFI: https://github.com/randombit/botan/blob/master/src/lib/ffi/ffi_rng.cpp#L51
