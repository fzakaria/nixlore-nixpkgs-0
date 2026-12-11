From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-tuwunel: update config names to align with tuwunel 2.* config
Date: Fri, 11 Dec 2026 10:51:02 +0000
Message-ID: <600487.rc4886644193@nixpkgs.nixlore.dev>
In-Reply-To: <600487.rc4885752553@nixpkgs.nixlore.dev>
References: <600487@nixpkgs.nixlore.dev> <600487.rc4885752553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600487#discussion_r4886644193
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211105102.Nw3hPK4Zue3MeJBJnY3_bJke_LfFeNLaA3Kaxf-TpAE@z>

> diff --git a/nixos/modules/services/matrix/tuwunel.nix b/nixos/modules/services/matrix/tuwunel.nix
> @@ -96,17 +152,17 @@ in
>                If set to `null`, tuwunel will listen on IPv4 and IPv6 localhost.
>              '';
>            };
> -          global.port = lib.mkOption {
> -            type = lib.types.listOf lib.types.port;
> -            default = [ 6167 ];
> +          global.http.listen.port = lib.mkOption {

nvm i should just read the comments in the example
maybe it should be `lib.types.either lib.types.port (lib.types.listOf lib.types.port)` instead?
