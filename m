From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovn: 25.09.2 -> 26.03.0
Date: Sat, 21 Mar 2026 00:20:26 +0000
Message-ID: <501700.rc2968491792@nixpkgs.nixlore.dev>
In-Reply-To: <501700.patch.0d604a5600f9@nixpkgs.nixlore.dev>
References: <501700@nixpkgs.nixlore.dev> <501700.patch.0d604a5600f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501700#discussion_r2968491792
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/ovn/package.nix b/pkgs/by-name/ov/ovn/package.nix
> @@ -49,29 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    (fetchpatch {
> -      url = "https://github.com/ovn-org/ovn/commit/f353dbd03cd7a3c06b1b728321749e5e276aafc0.patch";
> -      hash = "sha256-hXH2/tFFtVfrOFQZxmbS7grQeQnTejESU8w10E484PE=";
> -    })
> -
> -    # Fix test failures due to spurious Broken pipe on AT_CHECK stderr.
> -    # Posted: https://patchwork.ozlabs.org/project/ovn/patch/20251213030322.91112-1-ihar.hrachyshka@gmail.com/
> -    ./0001-tests-Ignore-AT_CHECK-stderr-for-grep-.-grep-q.patch

You forgot to remove the file.
