From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: Add dataDir options
Date: Fri, 26 Jun 2026 11:49:13 +0000
Message-ID: <529250.rc3481172738@nixpkgs.nixlore.dev>
In-Reply-To: <529250.rc3468967709@nixpkgs.nixlore.dev>
References: <529250@nixpkgs.nixlore.dev> <529250.rc3468967709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529250#discussion_r3481172738
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -305,8 +315,7 @@ in
>            RestrictNamespaces = true;
>            RestrictRealtime = true;
>            RestrictSUIDSGID = true;
> -          inherit StateDirectory;

Maybe i can use `BindPaths`  i never use it and i don't know if it's a good idea.
