From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mensa-sh: init at 0.1.4
Date: Sat, 21 Feb 2026 00:24:47 +0000
Message-ID: <491730.rc2835579654@nixpkgs.nixlore.dev>
In-Reply-To: <491730.patch.0cf131ee4e3b@nixpkgs.nixlore.dev>
References: <491730@nixpkgs.nixlore.dev> <491730.patch.0cf131ee4e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491730#discussion_r2835579654
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mensa-sh/package.nix b/pkgs/by-name/me/mensa-sh/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +          $out/share/mensa-sh/mensa-sh.data.gresource
> +    ln -s $out/bin/digital.fischers.mensash \
> +          $out/bin/mensa-sh
> +  '';
> +  src = fetchFromGitHub {
> +    owner = "importantus";
> +    repo = "mensa-sh-gnome";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
tag is encouraged over rev for safety reasons
