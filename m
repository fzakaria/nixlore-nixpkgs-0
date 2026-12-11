From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-tuwunel: update config names to align with tuwunel 2.* config
Date: Fri, 11 Dec 2026 10:37:41 +0000
Message-ID: <600487.rc4886504183@nixpkgs.nixlore.dev>
In-Reply-To: <600487.rc4885752553@nixpkgs.nixlore.dev>
References: <600487@nixpkgs.nixlore.dev> <600487.rc4885752553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600487#discussion_r4886504183
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211103741.pGmUiSOVsJ1GJedctWhipnXSFgWXPnsAVD1ynR4M9T4@z>

> diff --git a/nixos/modules/services/matrix/tuwunel.nix b/nixos/modules/services/matrix/tuwunel.nix
> @@ -96,17 +152,17 @@ in
>                If set to `null`, tuwunel will listen on IPv4 and IPv6 localhost.
>              '';
>            };
> -          global.port = lib.mkOption {
> -            type = lib.types.listOf lib.types.port;
> -            default = [ 6167 ];
> +          global.http.listen.port = lib.mkOption {

oh okay, i thought it was a single port because in the example it just says `port = 8008` and not `port = [8008]`
