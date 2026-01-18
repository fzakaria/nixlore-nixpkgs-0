From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add more upstream systemd tmpfiles
Date: Sun, 18 Jan 2026 10:43:52 +0000
Message-ID: <480807.rc2702305470@nixpkgs.nixlore.dev>
In-Reply-To: <480807.patch.6932f19db85c@nixpkgs.nixlore.dev>
References: <480807@nixpkgs.nixlore.dev> <480807.patch.6932f19db85c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480807#discussion_r2702305470
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
> @@ -276,6 +276,17 @@ in
>          ];
>        };
>  
> +    server-provisioned-key =
> +      { ... }:

The test is not working yet. Please wait with merging.  Gotta investigate
