From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/searx: fix and split into two tests
Date: Fri, 23 Oct 2026 17:11:09 +0000
Message-ID: <564242.rc4362240636@nixpkgs.nixlore.dev>
In-Reply-To: <564242.patch.7490d59f9b93@nixpkgs.nixlore.dev>
References: <564242@nixpkgs.nixlore.dev> <564242.patch.7490d59f9b93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564242#discussion_r4362240636
X-GitHub-Login: SuperSandro2000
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

Lets also switch to containers
