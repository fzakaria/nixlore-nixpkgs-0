From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-fonts: init at 0.1.0
Date: Mon, 12 Oct 2026 21:55:13 +0000
Message-ID: <572622.rc4252667715@nixpkgs.nixlore.dev>
In-Reply-To: <572622.patch.67570627dc6a@nixpkgs.nixlore.dev>
References: <572622@nixpkgs.nixlore.dev> <572622.patch.67570627dc6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572622#discussion_r4252667715
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/craft-fonts/package.nix b/pkgs/by-name/cr/craft-fonts/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "storytold";
> +    repo = "craft-fonts";
> +    rev = "8dcdacd5153e64560d109541a47d806f26f048c0";
> +    hash = "sha256-4E9OrthE5z39xFXpvpwn4Fn6RH3wX2sF56rZZejZT+I=";

```nix
rev = "3d9ab3a132ed0eff457e424226a435a901da30d3";
hash = "sha256-mNnDzBcOp1X10dzmiW0iBAkb74QjuzMO4slWudxXCTE=";
```
