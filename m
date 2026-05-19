From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendkim: fix CVEs
Date: Tue, 19 May 2026 13:07:08 +0000
Message-ID: <517633.rc3266502795@nixpkgs.nixlore.dev>
In-Reply-To: <517633.rc3265896990@nixpkgs.nixlore.dev>
References: <517633@nixpkgs.nixlore.dev> <517633.rc3265896990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517633#discussion_r3266502795
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opendkim/package.nix b/pkgs/by-name/op/opendkim/package.nix
> @@ -24,6 +25,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # TODO: remove when is merge
> +  patches = [
> +    (fetchpatch {
> +      # https://github.com/trusteddomainproject/OpenDKIM/pull/260
> +      name = "CVE-2020-35766.patch";
> +      url = "https://github.com/trusteddomainproject/OpenDKIM/commit/a3113fa58bcf21c5a59658c8953894065159e6a1.patch";
> +      hash = "sha256-R41wtdm4cCIWNpKgaX3e3P7BetbnTfTY9gAZoFls9HI=";
> +    })

Hi,

Yes, but only one of the fixes.
The second one was suggested by the community.

Best Regards
