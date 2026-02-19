From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minio: package abandoned by upstream
Date: Thu, 19 Feb 2026 13:44:39 +0000
Message-ID: <490996.c3927406217@nixpkgs.nixlore.dev>
In-Reply-To: <490996@nixpkgs.nixlore.dev>
References: <490996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490996#issuecomment-3927406217
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LeSuisse commented on #491337 

> We have a bunch of NixOS tests that would be great to convert to an alternative:
> 
>     * nixos/tests/atticd.nix
> 
>     * nixos/tests/clickhouse/s3.nix
> 
>     * nixos/tests/ente/default.nix
> 
>     * nixos/tests/nextcloud/with-objectstore.nix
> 
>     * nixos/tests/thanos.nix
> 
>     * nixos/tests/web-apps/lasuite-docs.nix
> 
> 
> I suppose the NixOS modules depending on Minio in some ways can be adjusted later on, users will need to handle the move between the services.
> 
>     * nixos/modules/services/development/athens.nix
> 
>     * nixos/modules/services/misc/gitea.nix
> 
>     * nixos/modules/services/web-apps/ente.md (documentation update)
> 
>     * nixos/modules/services/web-apps/hedgedoc.nix (documentation update)
> 
>     * nixos/modules/services/web-apps/outline.nix (documentation update)
> 
>     * nixos/modules/virtualisation/incus.nix
> 
> 
> (Did not look at the usage of `minio-client`...)
