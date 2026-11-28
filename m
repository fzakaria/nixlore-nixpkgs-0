From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: remove runc from the default extraRuntimes list
Date: Sat, 28 Nov 2026 21:25:53 +0000
Message-ID: <506856.rc4728866378@nixpkgs.nixlore.dev>
In-Reply-To: <506856@nixpkgs.nixlore.dev>
References: <506856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506856#discussion_r4728866378
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -311,6 +311,8 @@
>    and [containers-registries.conf(5)](https://github.com/containers/image/blob/main/docs/containers-registries.conf.5.md)
>    to migrate to the new configuration format.
>  
> +- `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
> +

Could you move this to the 27.05 release notes?
