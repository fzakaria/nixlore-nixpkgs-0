From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goldfish: init at 17.11.20
Date: Wed, 08 Oct 2025 04:00:27 +0000
Message-ID: <427863.rc2412440608@nixpkgs.nixlore.dev>
In-Reply-To: <427863.patch.41324c7ba9cc@nixpkgs.nixlore.dev>
References: <427863@nixpkgs.nixlore.dev> <427863.patch.41324c7ba9cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427863#discussion_r2412440608
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tb/tbox/package.nix b/pkgs/by-name/tb/tbox/package.nix
> @@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
>      description = "Glib-like multi-platform c library";
>      homepage = "https://docs.tboox.org";
>      license = licenses.asl20;
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.windows;

```suggestion
    platforms = with platforms; linux ++ windows;
```
