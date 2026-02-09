From: "different-name" <different-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/uwsm: Could not find entry
Date: Mon, 09 Feb 2026 08:53:04 +0000
Message-ID: <485123.c3870250020@nixpkgs.nixlore.dev>
In-Reply-To: <485123@nixpkgs.nixlore.dev>
References: <485123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485123#issuecomment-3870250020
X-GitHub-Login: different-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it is reading them:

```shell
> echo $XDG_DATA_DIRS
/nix/store/5zcjgcxhbgqd7nvqdgdfnr7s0b4fi29n-desktops/share:/home/diffy/.nix-profile/share:/nix/profile/share:/home/diffy/.local/state/nix/profile/share:/etc/profiles/per-user/diffy/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
> uwsm select
Default compositor ID unchanged: hyprland-uwsm.desktop.
> XDG_DATA_DIRS=/home/diffy/.nix-profile/share:/nix/profile/share:/home/diffy/.local/state/nix/profile/share:/etc/profiles/per-user/diffy/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share uwsm select
No choices found
```
