From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termsvg: 0.9.3 -> 0.10.0
Date: Thu, 06 Nov 2025 15:49:34 +0000
Message-ID: <448609.rc2499578479@nixpkgs.nixlore.dev>
In-Reply-To: <448609.rc2404157886@nixpkgs.nixlore.dev>
References: <448609@nixpkgs.nixlore.dev> <448609.rc2404157886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448609#discussion_r2499578479
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termsvg/package.nix b/pkgs/by-name/te/termsvg/package.nix
> @@ -6,13 +6,13 @@
>  
>  buildGoModule rec {
>    pname = "termsvg";
> -  version = "0.9.3";
> +  version = "0.9.4";
>  
>    src = fetchFromGitHub {
>      owner = "mrmarble";

This can be done in a separate PR.
