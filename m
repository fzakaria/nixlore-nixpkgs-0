From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Wed, 31 Dec 2025 05:19:25 +0000
Message-ID: <472353.rc2654821296@nixpkgs.nixlore.dev>
In-Reply-To: <472353.patch.b015d914e552@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.patch.b015d914e552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2654821296
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bore/bore.nix b/nixos/modules/services/networking/bore/bore.nix
> @@ -47,57 +47,58 @@ in
> [...]
> -          ''
> -          + (
> -            if isServer then
> -              ''--bind-addr="${v.bind-addr}" --bind-tunnels="${v.bind-tunnels}"''
> -            else
> -              ''--local-host="${v.local-host}" --port=${toString v.remote-port}''
> -          );
> +      mkBoreService =

Some formatting changes ended up in the "init tests" commit.
