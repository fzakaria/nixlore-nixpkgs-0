From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Wed, 22 Oct 2025 15:35:42 +0000
Message-ID: <445238.rc2452519877@nixpkgs.nixlore.dev>
In-Reply-To: <445238.rc2450133558@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.rc2450133558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r2452519877
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wanderer.nix b/nixos/modules/services/web-apps/wanderer.nix
> @@ -0,0 +1,300 @@
> [...]
> +      description = "wanderer web app";
> +      after = [
> +        "wanderer.service"
> +        "meilisearch.service"
> +      ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      path = [ pkgs.unionfs-fuse ];

Ah damnit, that's a leftover from an, uh, experiment. Removed.
