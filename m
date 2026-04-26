From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolvconf: Enable by default
Date: Sun, 26 Apr 2026 22:04:13 +0000
Message-ID: <512584.rc3144239059@nixpkgs.nixlore.dev>
In-Reply-To: <512584.rc3143817549@nixpkgs.nixlore.dev>
References: <512584@nixpkgs.nixlore.dev> <512584.rc3143817549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512584#discussion_r3144239059
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -369,6 +356,8 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
> 
>  - `systemd.network.*` has been updated to support all configuration options from upstream `networkd` version 259.
> 
> +- `networking.resolvconf.enable` is no longer predicated on the existence of `environment.etc."resolv.conf"`, and instead is set to false explicitly when systemd-resolved is in use.
> +

I would prefer the english explanation rather than the Nix quote myself. I did add a bit about the assertion - how does it sound now?
