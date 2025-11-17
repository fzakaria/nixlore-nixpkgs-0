From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/guacamole: client option defined in server module
Date: Mon, 17 Nov 2025 14:02:21 +0000
Message-ID: <462487.rc2534195379@nixpkgs.nixlore.dev>
In-Reply-To: <462487.patch.598f6dd4fc04@nixpkgs.nixlore.dev>
References: <462487@nixpkgs.nixlore.dev> <462487.patch.598f6dd4fc04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462487#discussion_r2534195379
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/guacamole-server.nix b/nixos/modules/services/web-apps/guacamole-server.nix
> @@ -39,36 +39,10 @@ in
>          '';
>          type = lib.types.port;
>        };
> -
> -      logbackXml = lib.mkOption {

Add `lib.mkRemovedOptionModule` for these two, since they should not appear here. `lib.mkRenamedOptionModule` is also okayish
