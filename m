From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/searx: fix and split into two tests
Date: Thu, 12 Nov 2026 16:12:45 +0000
Message-ID: <564242.rc4553032647@nixpkgs.nixlore.dev>
In-Reply-To: <564242.rc4362240636@nixpkgs.nixlore.dev>
References: <564242@nixpkgs.nixlore.dev> <564242.rc4362240636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564242#discussion_r4553032647
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/searx.nix b/nixos/tests/searx.nix
> @@ -1,103 +1,107 @@
> [...]
> -          }
> -        ];
> -        plugins = { };
> -        server = {
> -          port = "8080";
> -          bind_address = "0.0.0.0";
> -          secret_key = "$SEARX_SECRET_KEY";
> +    nodes.machine = {

Done.
