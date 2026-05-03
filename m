From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: 1.13.20 -> 2.0.8
Date: Sun, 03 May 2026 11:26:22 +0000
Message-ID: <512244.rc3178032539@nixpkgs.nixlore.dev>
In-Reply-To: <512244.patch.bd2d51b526bd@nixpkgs.nixlore.dev>
References: <512244@nixpkgs.nixlore.dev> <512244.patch.bd2d51b526bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512244#discussion_r3178032539
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chipsec/package.nix b/pkgs/by-name/ch/chipsec/package.nix
> @@ -10,19 +10,22 @@
> [...]
> -    hash = "sha256-TSw/1NdPGefWXRMleXTeLWDgRw/m+luIQ0lF8UlgfLs=";
> +    hash = "sha256-SrQIEcRJHabrFRV50UJKnGmtq5kDpVKqbdq0W2+0Dqc=";
>    };
>  
>    patches = [
> -    ./log-path.diff
> +    ./patches/log-path.diff
> +    ./patches/namespace_packages.diff

Where does this patch come from?  Is it upstream?  If not, why not?  (Ideally this would be explained in a comment.)
