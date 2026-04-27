From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screenie: init at 20120406
Date: Mon, 27 Apr 2026 21:42:02 +0000
Message-ID: <513781.rc3150344820@nixpkgs.nixlore.dev>
In-Reply-To: <513781.patch.4d8b1bd07b43@nixpkgs.nixlore.dev>
References: <513781@nixpkgs.nixlore.dev> <513781.patch.4d8b1bd07b43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513781#discussion_r3150344820
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/screenie/package.nix b/pkgs/by-name/sc/screenie/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +          screenie --help 2>&1 > help.txt || true
> +          grep "screenie - terminal screen-session handler\." help.txt
> +          touch $out
> +        '';
> +  };
> +
> +  meta = with lib; {
> +    description = "Lightweight GNU screen(1) wrapper";

```suggestion
    description = "Lightweight GNU screen wrapper";
```
