From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Mon, 08 Dec 2025 21:21:25 +0000
Message-ID: <458881.rc2600181219@nixpkgs.nixlore.dev>
In-Reply-To: <458881.rc2599727464@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.rc2599727464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r2600181219
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-advisory-db/package.nix b/pkgs/by-name/ru/rust-advisory-db/package.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +  owner = "rustsec";
> +  repo = "advisory-db";
> +  rev = "2ada48518d0e12b773af966e411d5e3418951825";
> +  hash = "sha256-/BHC9R/M4O2AK2iLXbkeX8koDhG1uR+3koIkOfiJEv0=";
> +
> +  meta = {
> +    description = "repository of security advisories filed against Rust crates";

I haven't checked, but it is in by-name so I hope that the bot can do it.
