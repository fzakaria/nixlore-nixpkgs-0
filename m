From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ownserver: init at 0.7.1
Date: Tue, 09 Dec 2025 18:12:55 +0000
Message-ID: <469114.rc2603771249@nixpkgs.nixlore.dev>
In-Reply-To: <469114.rc2600609498@nixpkgs.nixlore.dev>
References: <469114@nixpkgs.nixlore.dev> <469114.rc2600609498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469114#discussion_r2603771249
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ow/ownserver/package.nix b/pkgs/by-name/ow/ownserver/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  fetchFromGitHub,
> +  pkg-config,
> +  openssl,
> +  stdenv,
> +  darwin,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

Done.
I also removed optional `apple_sdk` for darwin because I saw that [darwin builds failed because of it](https://github.com/NixOS/nixpkgs/actions/runs/20045721001/job/57490732783?pr=469114).
I have no idea about darwin so tell me if I did the right thing.
