From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidtime-desktop: init at 0.0.42
Date: Mon, 21 Jul 2025 02:28:02 +0000
Message-ID: <426985.rc2218083232@nixpkgs.nixlore.dev>
In-Reply-To: <426985.patch.036b6bcfb0e6@nixpkgs.nixlore.dev>
References: <426985@nixpkgs.nixlore.dev> <426985.patch.036b6bcfb0e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426985#discussion_r2218083232
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solidtime-desktop/package.nix b/pkgs/by-name/so/solidtime-desktop/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "solidtime-desktop";
> +  version = "0.0.39";
> +
> +  src = fetchFromGitHub {
> +    owner = "solidtime-io";
> +    repo = "solidtime-desktop";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
