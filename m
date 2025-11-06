From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jameica: jameica now has version 2.12.0 tagged
Date: Thu, 06 Nov 2025 17:47:59 +0000
Message-ID: <458836.rc2500128581@nixpkgs.nixlore.dev>
In-Reply-To: <458836.patch.a97ad4bf5bab@nixpkgs.nixlore.dev>
References: <458836@nixpkgs.nixlore.dev> <458836.patch.a97ad4bf5bab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458836#discussion_r2500128581
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jameica/package.nix b/pkgs/by-name/ja/jameica/package.nix
> @@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
>      owner = "willuhn";
>      repo = "jameica";
>      # Releases currently happen on branches named like the version number. Rev of the "2.12.0" branch.
> -    rev = "b74b160643b18171d2d185b80b60e82a02a75898";
> +    rev = version;

```suggestion
    tag = version;
```

also please delete the comment above, it's now outdated.
