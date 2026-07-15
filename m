From: "mcuste" <mcuste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flytectl: modernize, bump, adopt
Date: Wed, 15 Jul 2026 16:46:47 +0000
Message-ID: <541717.rc3589165301@nixpkgs.nixlore.dev>
In-Reply-To: <541717.patch.a62c15c6a660@nixpkgs.nixlore.dev>
References: <541717@nixpkgs.nixlore.dev> <541717.patch.a62c15c6a660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541717#discussion_r3589165301
X-GitHub-Login: mcuste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flytectl/package.nix b/pkgs/by-name/fl/flytectl/package.nix
> @@ -1,64 +1,63 @@
> [...]
>    __structuredAttrs = true;
>  
>    src = fetchFromGitHub {
>      owner = "flyteorg";
>      repo = "flyte";
> -    tag = "flytectl/v${finalAttrs.version}";
> -    hash = "sha256-p6fU+BLvhwK+4zDNBy4jwtvIll+s4jXmpYIF1mfeoB4=";
> +    tag = "v${finalAttrs.version}";

this is the platform software tag, not `flytectl` tag.
