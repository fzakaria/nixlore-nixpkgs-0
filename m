From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cockpit-zfs, fzf-zsh-plugin, jmc2obj, melos: add update script and update
Date: Sun, 19 Apr 2026 20:02:11 +0000
Message-ID: <499297.rc3107424623@nixpkgs.nixlore.dev>
In-Reply-To: <499297.patch.be3273088cff@nixpkgs.nixlore.dev>
References: <499297@nixpkgs.nixlore.dev> <499297.patch.be3273088cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499297#discussion_r3107424623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jm/jmc2obj/package.nix b/pkgs/by-name/jm/jmc2obj/package.nix
> @@ -4,20 +4,21 @@
> [...]
>    pname = "j-mc-2-obj";
> -  version = "126";
> +  version = "128";
>  
>    src = fetchFromGitHub {
>      owner = "jmc2obj";
>      repo = "j-mc-2-obj";
>      rev = version;

```suggestion
    tag = version;
```
