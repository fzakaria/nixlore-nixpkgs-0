From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: Add dataDir options
Date: Wed, 24 Jun 2026 17:18:20 +0000
Message-ID: <529250.rc3468967709@nixpkgs.nixlore.dev>
In-Reply-To: <529250.patch.9dbd73b1832e@nixpkgs.nixlore.dev>
References: <529250@nixpkgs.nixlore.dev> <529250.patch.9dbd73b1832e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529250#discussion_r3468967709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -305,8 +315,7 @@ in
>            RestrictNamespaces = true;
>            RestrictRealtime = true;
>            RestrictSUIDSGID = true;
> -          inherit StateDirectory;

I would think it will be easier to maintain this when we only allow paths under /var/lib
