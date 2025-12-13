From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] convertwithmoss: init at 20.3.0
Date: Sat, 13 Dec 2025 07:39:25 +0000
Message-ID: <470158.rc2616153067@nixpkgs.nixlore.dev>
In-Reply-To: <470158.rc2615332038@nixpkgs.nixlore.dev>
References: <470158@nixpkgs.nixlore.dev> <470158.rc2615332038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470158#discussion_r2616153067
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/convertwithmoss/package.nix b/pkgs/by-name/co/convertwithmoss/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  glib,
> +  gtk3,
> +  libxxf86vm,
> +  libxtst,
> +  libGL,
> +  nix-update-script,
> +}:
> +maven.buildMavenPackage rec {

```console
       error: expected a set but found a function: «lambda @ /home/user/repos/nixpkgs/pkgs/by-name/co/convertwithmoss/package.nix:15:26»
```
