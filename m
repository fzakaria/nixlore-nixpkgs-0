From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] birdnet-analyzer: init at 2.4.0-unstable-2026-06-12
Date: Sun, 31 May 2026 03:53:52 +0000
Message-ID: <520144.rc3329672064@nixpkgs.nixlore.dev>
In-Reply-To: <520144.rc3291585018@nixpkgs.nixlore.dev>
References: <520144@nixpkgs.nixlore.dev> <520144.rc3291585018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520144#discussion_r3329672064
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/birdnet/default.nix b/pkgs/development/python-modules/birdnet/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    psutil
> +    pyarrow
> +    kagglehub
> +    tensorflow
> +  ];
> +
> +  # Tries to download model weights during tests
> +  doCheck = false;

Probably, but I don't really know what files nor where they need to go. I'm fine just testing this manually as I use this program pretty often.
