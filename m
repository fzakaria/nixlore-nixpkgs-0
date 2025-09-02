From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clickhouse: 25.7.5.34-stable -> 25.8.2.29-lts
Date: Tue, 02 Sep 2025 16:47:37 +0000
Message-ID: <439142.rc2316646804@nixpkgs.nixlore.dev>
In-Reply-To: <439142.patch.f0f005c8123d@nixpkgs.nixlore.dev>
References: <439142@nixpkgs.nixlore.dev> <439142.patch.f0f005c8123d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439142#discussion_r2316646804
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
> @@ -101,6 +101,10 @@ llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
>      substituteInPlace src/Storages/System/StorageSystemLicenses.sh \

We don't need this anymore (well, if `lts.nix` was the one being bumped).
