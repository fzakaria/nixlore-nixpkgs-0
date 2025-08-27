From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: refactor icon theme derivations
Date: Wed, 27 Aug 2025 03:24:15 +0000
Message-ID: <433107.rc2302742455@nixpkgs.nixlore.dev>
In-Reply-To: <433107.r3158147534@nixpkgs.nixlore.dev>
References: <433107@nixpkgs.nixlore.dev> <433107.r3158147534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433107#discussion_r2302742455
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marwaita-icons/package.nix b/pkgs/by-name/ma/marwaita-icons/package.nix
> @@ -15,7 +16,7 @@ stdenvNoCC.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "darkomarko42";
>      repo = "marwaita-icons";
> -    rev = version;
> +    tag = version;

Unrelated
