From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-conduit: default database backend to rocksdb on 27.05 or later
Date: Fri, 02 Jan 2026 06:13:06 +0000
Message-ID: <475068.rc2656908965@nixpkgs.nixlore.dev>
In-Reply-To: <475068.r3622285038@nixpkgs.nixlore.dev>
References: <475068@nixpkgs.nixlore.dev> <475068.r3622285038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475068#discussion_r2656908965
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -64,6 +64,8 @@
>  
>  - All Xfce packages have been moved to top level (e.g. if you previously added `pkgs.xfce.xfce4-whiskermenu-plugin` to `environment.systemPackages`, you will need to change it to `pkgs.xfce4-whiskermenu-plugin`). The `xfce` scope will be removed in NixOS 26.11.
>  
> +- `matrix-conduit` now uses rocksdb as the default database backend in the system.stateVersion 26.05 or later. A manual migration is necessary if you used sqlite as the backend before.

grammar/formatting nit

```suggestion
- `matrix-conduit` now uses rocksdb as the default database backend when `system.stateVersion` is set to `"26.05"` or later. A manual migration is necessary if you used sqlite as the backend before.
```
