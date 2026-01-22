From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/traefik: refactor
Date: Thu, 22 Jan 2026 21:12:34 +0000
Message-ID: <482512.rc2718650051@nixpkgs.nixlore.dev>
In-Reply-To: <482512.rc2718634685@nixpkgs.nixlore.dev>
References: <482512@nixpkgs.nixlore.dev> <482512.rc2718634685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482512#discussion_r2718650051
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -471,7 +468,7 @@ in
>            };
>          };
>        };
> -      dynamicConfigOptions = {
> +      dynamic.files."pangolin".settings = {

Pangolin is supposed to hook into traefik completely. You aren't supposed to have your own configuration alongside pangolin.
