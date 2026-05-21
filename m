From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/immich: fix matplotlib warning in machine-learning; python314Packages.rapidocr: fix compatibility with Immich
Date: Thu, 21 May 2026 20:04:30 +0000
Message-ID: <522428.rc3283989372@nixpkgs.nixlore.dev>
In-Reply-To: <522428.rc3278236922@nixpkgs.nixlore.dev>
References: <522428@nixpkgs.nixlore.dev> <522428.rc3278236922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522428#discussion_r3283989372
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -380,6 +380,7 @@ in
>        MACHINE_LEARNING_WORKERS = "1";
>        MACHINE_LEARNING_WORKER_TIMEOUT = "120";
>        MACHINE_LEARNING_CACHE_FOLDER = "/var/cache/immich";
> +      MPLCONFIGDIR = "/var/cache/immich";

> especially as on demand importing is kinda an anti feature in python.

Not anymore: https://peps.python.org/pep-0810/
