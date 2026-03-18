From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {maintainers, mdwatch, nightdiamond-cursors}: update vimlinuz username
Date: Wed, 18 Mar 2026 19:02:23 +0000
Message-ID: <499817.rc2955621111@nixpkgs.nixlore.dev>
In-Reply-To: <499817.patch.d90ddb9d40d2@nixpkgs.nixlore.dev>
References: <499817@nixpkgs.nixlore.dev> <499817.patch.d90ddb9d40d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499817#discussion_r2955621111
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -28402,6 +28396,12 @@
>      githubId = 7235381;
>      name = "Ondřej Kvapil";
>    };
> +  vimlinuz = {

Could you reword the first commit to something like:

> maintainers: santosh -> vimlinuz

and ensure all usage of `lib.maintainers.santosh` are updated in that commit
