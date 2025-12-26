From: "mattkang" <mattkang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gurk-rs: 0.6.4 -> 0.8.0
Date: Fri, 26 Dec 2025 12:22:02 +0000
Message-ID: <474301.rc2648124973@nixpkgs.nixlore.dev>
In-Reply-To: <474301.rc2648069502@nixpkgs.nixlore.dev>
References: <474301@nixpkgs.nixlore.dev> <474301.rc2648069502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474301#discussion_r2648124973
X-GitHub-Login: mattkang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/gurk-rs/package.nix b/pkgs/by-name/gu/gurk-rs/package.nix
> @@ -10,25 +10,24 @@
> [...]
>    nix-update-script,
> -  gurk-rs,
>  }:
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "gurk-rs";
> -  version = "0.6.4";
> +  version = "0.8.0-dev";

@Aleksanaa this is now failing `versionCheckPhase`. Any suggestions? I could remove the version check altogether, but this seems worse. FYI, I initially used `0.8.0-dev` because that's what is actually output by running `gurk --version`
