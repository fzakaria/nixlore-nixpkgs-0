From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracker: init at 0.1.15
Date: Thu, 04 Dec 2025 05:49:21 +0000
Message-ID: <467625.rc2587663828@nixpkgs.nixlore.dev>
In-Reply-To: <467625.patch.86d1398a0537@nixpkgs.nixlore.dev>
References: <467625@nixpkgs.nixlore.dev> <467625.patch.86d1398a0537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467625#discussion_r2587663828
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracker/package.nix b/pkgs/by-name/tr/tracker/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "tracker";
> +  version = "0.1.15";
> +
> +  src = fetchFromGitHub {
> +    owner = "ShenMian";
> +    repo = "tracker";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
