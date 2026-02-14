From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-dcpt720dw: init at 3.5.0-1
Date: Sat, 14 Feb 2026 21:38:48 +0000
Message-ID: <460141.rc2807953176@nixpkgs.nixlore.dev>
In-Reply-To: <460141.patch.96524407a4a1@nixpkgs.nixlore.dev>
References: <460141@nixpkgs.nixlore.dev> <460141.patch.96524407a4a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460141#discussion_r2807953176
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-dcpt720dw/package.nix b/pkgs/by-name/cu/cups-brother-dcpt720dw/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  ghostscript,
> +  coreutils,
> +  gnugrep,
> +  which,
> +  file,
> +  gnused,
> +  dpkg,
> +  makeWrapper,

```suggestion
  makeBinaryWrapper,
```
