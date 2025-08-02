From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] crispy-doom: refactor, add missing dependencies, add optional truecolor support, add myself as maintainer
Date: Sat, 02 Aug 2025 11:34:54 +0000
Message-ID: <430346.rc2249218510@nixpkgs.nixlore.dev>
In-Reply-To: <430346.patch.b4d2664f99b9@nixpkgs.nixlore.dev>
References: <430346@nixpkgs.nixlore.dev> <430346.patch.b4d2664f99b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430346#discussion_r2249218510
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crispy-doom/package.nix b/pkgs/by-name/cr/crispy-doom/package.nix
> @@ -1,54 +1,70 @@
> [...]
>        Its name means that 640x400 looks \"crisp\" and is also a slight reference to its origin.
>      '';
> +    mainProgram = "crispy-doom";
>      license = lib.licenses.gpl2Plus;
>      platforms = lib.platforms.unix;
> -    maintainers = with lib.maintainers; [ neonfuz ];
> +    maintainers = with lib.maintainers; [
> +      Gliczy

```suggestion
      Gliczy
      keenanweaver
```
