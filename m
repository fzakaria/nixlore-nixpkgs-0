From: "jpteb" <jpteb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-rpxy: init at 0.10.4
Date: Sun, 01 Mar 2026 09:20:31 +0000
Message-ID: <495387.rc2868698596@nixpkgs.nixlore.dev>
In-Reply-To: <495387.rc2868613021@nixpkgs.nixlore.dev>
References: <495387@nixpkgs.nixlore.dev> <495387.rc2868613021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495387#discussion_r2868698596
X-GitHub-Login: jpteb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-rpxy/package.nix b/pkgs/by-name/ru/rust-rpxy/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "rust-rpxy";
> +  version = "0.10.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "junkurihara";
> +    repo = "rust-rpxy";
> +    rev = finalAttrs.version;

Fixed in the newest commit.
