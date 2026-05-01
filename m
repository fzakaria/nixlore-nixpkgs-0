From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orioledb: init at 17.20
Date: Fri, 01 May 2026 14:31:31 +0000
Message-ID: <513940.rc3173564863@nixpkgs.nixlore.dev>
In-Reply-To: <513940.patch.4160692646ef@nixpkgs.nixlore.dev>
References: <513940@nixpkgs.nixlore.dev> <513940.patch.4160692646ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513940#discussion_r3173564863
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -16,13 +16,16 @@ let
>      postgresql_18 = ./18.nix;
>    };
>  
> +  buildPostgresql =
> +    args: self.callPackage (import ./generic.nix args) { inherit buildPostgresql self; };

Why are not implementing the finalAttrs interface here?
