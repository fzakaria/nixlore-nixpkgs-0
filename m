From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendkim: fix CVEs
Date: Fri, 08 May 2026 08:12:31 +0000
Message-ID: <517633.rc3207327225@nixpkgs.nixlore.dev>
In-Reply-To: <517633.patch.7c3b0c71f635@nixpkgs.nixlore.dev>
References: <517633@nixpkgs.nixlore.dev> <517633.patch.7c3b0c71f635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517633#discussion_r3207327225
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opendkim/package.nix b/pkgs/by-name/op/opendkim/package.nix
> @@ -24,6 +25,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      url = "https://github.com/trusteddomainproject/OpenDKIM/commit/7c70ee7c86da1cecc621182355cc950d3b193314.patch";
> +      hash = "sha256-QtxiRM+/NDlQhfGB8XNX1M1PtQyXXarawoF+8pTTMVo=";
> +    })
> +    (fetchpatch {
> +      name = "fix-old-style-dkimf_base64_encode_file.patch";
> +      url = "https://github.com/trusteddomainproject/OpenDKIM/commit/3f0aa0a31c11b9924f826708535071b68c22b731.patch";
> +      hash = "sha256-nQCBGef2kjs9ZyHwPreNPQYW6jBOBTDhVq9RyeGSN/Y=";
> +    })

Are those commits merged in `master` already. If so, can you link the PRs and add a comment (like `# TODO: remove when updating to the next release`).
