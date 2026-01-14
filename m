From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprlog: init at 0.1.0
Date: Wed, 14 Jan 2026 05:37:14 +0000
Message-ID: <479935.rc2689030134@nixpkgs.nixlore.dev>
In-Reply-To: <479935.patch.07b9a03fb23a@nixpkgs.nixlore.dev>
References: <479935@nixpkgs.nixlore.dev> <479935.patch.07b9a03fb23a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479935#discussion_r2689030134
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlog/package.nix b/pkgs/by-name/hy/hyprlog/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "hyprlog";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "gusjengis";
> +    repo = "hyprlog";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
