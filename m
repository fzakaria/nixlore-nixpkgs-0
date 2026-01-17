From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Sat, 17 Jan 2026 00:09:12 +0000
Message-ID: <458881.rc2700381963@nixpkgs.nixlore.dev>
In-Reply-To: <458881.rc2682646739@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.rc2682646739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r2700381963
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-advisory-db/package.nix b/pkgs/by-name/ru/rust-advisory-db/package.nix
> @@ -0,0 +1,19 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +}:
> +fetchFromGitHub {
> +  pname = "rust-advisory-db";

I have ideas for making rust packages have fine-grained dep tracking, but I currently do not have the motivation to implement it, and would require manual intervention for each package to migrate to it. This is machinery is a good band-aid before something like that comes along.
