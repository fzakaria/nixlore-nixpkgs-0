From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: mark package as insecure
Date: Thu, 19 Feb 2026 13:34:04 +0000
Message-ID: <491337.c3927351463@nixpkgs.nixlore.dev>
In-Reply-To: <491337@nixpkgs.nixlore.dev>
References: <491337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491337#issuecomment-3927351463
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a bunch of NixOS tests that would be great to convert to an alternative:
* nixos/tests/atticd.nix
* nixos/tests/clickhouse/s3.nix
* nixos/tests/ente/default.nix
* nixos/tests/nextcloud/with-objectstore.nix
* nixos/tests/thanos.nix
* nixos/tests/web-apps/lasuite-docs.nix


I suppose the NixOS modules depending on Minio in some ways can be adjusted later on, users will need to handle the move between the services.
* nixos/modules/services/development/athens.nix
* nixos/modules/services/misc/gitea.nix
* nixos/modules/services/web-apps/ente.md (documentation update)
* nixos/modules/services/web-apps/hedgedoc.nix (documentation update)
* nixos/modules/services/web-apps/outline.nix (documentation update)
* nixos/modules/virtualisation/incus.nix


(Did not look at the usage of `minio-client`...)
