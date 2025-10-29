From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-shimeji: init at 0.0.2-unstable-2025-10-28
Date: Wed, 29 Oct 2025 07:43:35 +0000
Message-ID: <456583.rc2472014782@nixpkgs.nixlore.dev>
In-Reply-To: <456583.patch.5f4796e60ee1@nixpkgs.nixlore.dev>
References: <456583@nixpkgs.nixlore.dev> <456583.patch.5f4796e60ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456583#discussion_r2472014782
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-shimeji/package.nix b/pkgs/by-name/wl/wl-shimeji/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  pname = "shimejictl";
> +  version = "0.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "CluelessCatBurger";
> +    repo = "wl_shimeji";
> +    rev = "9ad350f23d2121a4717f6215b32221d77543e0ca";
> +    hash = "sha256-ME/Mbasi6DfJ0N9OX3imy9VPrZhgHwBn271+TbUDT3M=";

(obviously regenerate the hash)
