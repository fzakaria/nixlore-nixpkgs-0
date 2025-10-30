From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-shimeji: init at 0.0.2-unstable-2025-10-28
Date: Thu, 30 Oct 2025 20:16:46 +0000
Message-ID: <456583.rc2479402118@nixpkgs.nixlore.dev>
In-Reply-To: <456583.rc2479375084@nixpkgs.nixlore.dev>
References: <456583@nixpkgs.nixlore.dev> <456583.rc2479375084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456583#discussion_r2479402118
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-shimeji/package.nix b/pkgs/by-name/wl/wl-shimeji/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  pname = "wl-shimeji";
> +  version = "0.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "CluelessCatBurger";
> +    repo = "wl_shimeji";
> +    rev = "bf0150a313c3df271d249d3e14a17b48193f67e8";
> +    hash = "sha256-ag3MHyyfo+2yZxPSBZgBsVZ4a6nLSv1KMUcYS34lIiM=";

Noticed that the the cli output at `0.0.2`is quite chatty by default

https://github.com/user-attachments/assets/a9b22833-a270-4263-8ef1-01699f9c4e85

red being output of drv built from tag 0.0.2
green being the revision used presently
