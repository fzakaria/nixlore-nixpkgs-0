From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: use isolated /dev/shm for frame buffers
Date: Fri, 21 Aug 2026 21:50:48 +0000
Message-ID: <555151.rc3833953278@nixpkgs.nixlore.dev>
In-Reply-To: <555151.rc3832989191@nixpkgs.nixlore.dev>
References: <555151@nixpkgs.nixlore.dev> <555151.rc3832989191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555151#discussion_r3833953278
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -787,6 +787,7 @@ in
>  
>          # Caches
>          PrivateTmp = true;
> +        TemporaryFileSystem = "/dev/shm:mode=1777,nosuid,nodev";

None in particular, roughly just copied what the mount looks like locally.
