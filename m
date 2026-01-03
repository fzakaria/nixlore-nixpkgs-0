From: "zSuperx" <zSuperx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Sat, 03 Jan 2026 01:12:55 +0000
Message-ID: <472353.rc2658623517@nixpkgs.nixlore.dev>
In-Reply-To: <472353.rc2654821296@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.rc2654821296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2658623517
X-GitHub-Login: zSuperx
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

My apologies, I believe this commit was really not supposed to be updated. It's just that the previous CI run failed (due to some network error I think?), and I needed some way to push and rerun the workflow. I'll reset and commit this accordingly after I address the other feedback you left. 

Thanks!
