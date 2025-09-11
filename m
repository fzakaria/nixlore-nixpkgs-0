From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: XDG Base Directory Specification environment variables
Date: Thu, 11 Sep 2025 10:02:31 +0000
Message-ID: <432111.rc2339915755@nixpkgs.nixlore.dev>
In-Reply-To: <432111.patch.d2a37af6c736@nixpkgs.nixlore.dev>
References: <432111@nixpkgs.nixlore.dev> <432111.patch.d2a37af6c736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432111#discussion_r2339915755
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/directories.nix b/nixos/modules/config/xdg/directories.nix
> @@ -0,0 +1,49 @@
> +{ config, lib, ... }:
> +{
> +  meta = {
> +    maintainers = lib.maintainers.sandarukasa ++ lib.teams.freedesktop.members;

Sorry i didn't notice this one earlier. this should be the last thing
```suggestion
    maintainers = [ lib.maintainers.sandarukasa ] ++ lib.teams.freedesktop.members;
```
