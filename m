From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: add vim common hardeningDisable flags
Date: Sun, 05 Apr 2026 08:23:59 +0000
Message-ID: <506844.c4188523272@nixpkgs.nixlore.dev>
In-Reply-To: <506844@nixpkgs.nixlore.dev>
References: <506844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506844#issuecomment-4188523272
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also see https://github.com/NixOS/nixpkgs/pull/506853 which changes vim to disable `strictflexarrays1` instead of `fortify` when using clang. If that PR gets merged first then this will need to be rebased and updated to pass `stdenv` to `callPackage ./common.nix`.
