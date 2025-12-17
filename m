From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-dfr: 0.3.5 -> 0.3.6
Date: Wed, 17 Dec 2025 11:05:35 +0000
Message-ID: <471579.rc2626620887@nixpkgs.nixlore.dev>
In-Reply-To: <471579.rc2626270617@nixpkgs.nixlore.dev>
References: <471579@nixpkgs.nixlore.dev> <471579.rc2626270617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471579#discussion_r2626620887
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiny-dfr/package.nix b/pkgs/by-name/ti/tiny-dfr/package.nix
> @@ -16,16 +16,16 @@
>  
>  rustPlatform.buildRustPackage rec {

Just commit the change with `--amend` and then force push with lease; See the [Create PR](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests) section 7 of `nixpkgs`. :)
