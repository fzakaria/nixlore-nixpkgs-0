From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qqmusic: init darwin at 10.9.6.2
Date: Mon, 27 Oct 2025 20:16:34 +0000
Message-ID: <454489.rc2466962859@nixpkgs.nixlore.dev>
In-Reply-To: <454489.patch.d09af296e4ec@nixpkgs.nixlore.dev>
References: <454489@nixpkgs.nixlore.dev> <454489.patch.d09af296e4ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454489#discussion_r2466962859
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qqmusic/package.nix b/pkgs/by-name/qq/qqmusic/package.nix
> @@ -28,110 +33,69 @@
> [...]
> +      nspr
> +      nss
> +      pango
> +      pciutils
> +      udev
> +      xorg
> +      ;
> +  }

```suggestion
  callPackage ./linux.nix {
    inherit
      meta
      pname
      ;
  }
```
