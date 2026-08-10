From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchFromTangled: init
Date: Mon, 10 Aug 2026 12:26:16 +0000
Message-ID: <551110.rc3749440363@nixpkgs.nixlore.dev>
In-Reply-To: <551110.patch.27237d4c5921@nixpkgs.nixlore.dev>
References: <551110@nixpkgs.nixlore.dev> <551110.patch.27237d4c5921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551110#discussion_r3749440363
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-run/nix-run.nix b/pkgs/by-name/ni/nix-run/nix-run.nix
> @@ -15,10 +15,10 @@
>  mkDerivation rec {
>    pname = "nix-run";
>    version = "0.1.0.0-alpha.2";
> -  src = fetchgit {
> -    url = "https://tangled.org/did:plc:mojgntlezho4qt7uvcfkdndg/nix-run";
> +  src = fetchFromTangled {
> +    did = "did:plc:mojgntlezho4qt7uvcfkdndg/nix-run";

Shouldn't this use the repo DID directly? (instead of owner DID + repo name)
