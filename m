From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdktf-cli: migrate from nodePackages
Date: Thu, 02 Oct 2025 17:28:50 +0000
Message-ID: <448030.rc2399559875@nixpkgs.nixlore.dev>
In-Reply-To: <448030.patch.445d18171f87@nixpkgs.nixlore.dev>
References: <448030@nixpkgs.nixlore.dev> <448030.patch.445d18171f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448030#discussion_r2399559875
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdktf-cli/package.nix b/pkgs/by-name/cd/cdktf-cli/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "cdktf-cli";
> +  version = "0.21.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "hashicorp";
> +    repo = "terraform-cdk";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
