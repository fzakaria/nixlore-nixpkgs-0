From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendkim: fix CVEs
Date: Tue, 19 May 2026 13:05:26 +0000
Message-ID: <517633.rc3266490556@nixpkgs.nixlore.dev>
In-Reply-To: <517633.rc3265899900@nixpkgs.nixlore.dev>
References: <517633@nixpkgs.nixlore.dev> <517633.rc3265899900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517633#discussion_r3266490556
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opendkim/package.nix b/pkgs/by-name/op/opendkim/package.nix
> @@ -24,6 +25,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      hash = "sha256-QtxiRM+/NDlQhfGB8XNX1M1PtQyXXarawoF+8pTTMVo=";
> +    })
> +    (fetchpatch {
> +      # https://github.com/trusteddomainproject/OpenDKIM/pull/261
> +      name = "fix-old-style-dkimf_base64_encode_file.patch";
> +      url = "https://github.com/trusteddomainproject/OpenDKIM/commit/3f0aa0a31c11b9924f826708535071b68c22b731.patch";
> +      hash = "sha256-nQCBGef2kjs9ZyHwPreNPQYW6jBOBTDhVq9RyeGSN/Y=";
> +    })

Hi,

This fixes a compilation issue for darwin.

Best Regards
