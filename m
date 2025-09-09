From: "JacoMalan1" <JacoMalan1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana-cli: 1.18.26 -> 2.3.8
Date: Tue, 09 Sep 2025 12:10:51 +0000
Message-ID: <440865.rc2333308357@nixpkgs.nixlore.dev>
In-Reply-To: <440865.rc2328925643@nixpkgs.nixlore.dev>
References: <440865@nixpkgs.nixlore.dev> <440865.rc2328925643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440865#discussion_r2333308357
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solana-cli/package.nix b/pkgs/by-name/so/solana-cli/package.nix
> @@ -36,37 +38,26 @@
>    ],
>  }:
>  let
> -  version = "1.18.26";
> -  hash = "sha256-sJ0Zn5GMi64/S8zqomL/dYRVW8SOQWsP+bpcdatJC0A=";
> -  rocksdb = rocksdb_8_3;
> +  version = "3.0.0";

Yeah, that's not unreasonable, I'll drop the version to 2.3.8
