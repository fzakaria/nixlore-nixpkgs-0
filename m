From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtme-ng: init at 1.41
Date: Wed, 22 Jul 2026 01:15:42 +0000
Message-ID: <538709.rc3626745649@nixpkgs.nixlore.dev>
In-Reply-To: <538709.patch.af50e095861c@nixpkgs.nixlore.dev>
References: <538709@nixpkgs.nixlore.dev> <538709.patch.af50e095861c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538709#discussion_r3626745649
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virtme-ng/package.nix b/pkgs/by-name/vi/virtme-ng/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +      openssh
> +      kmod
> +      file
> +      glibc.bin # getent
> +    ])
> +  ];
> +
> +  doCheck = false;

can you attach some reason here
