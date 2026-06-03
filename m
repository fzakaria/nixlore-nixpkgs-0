From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libre-caslon: use installFonts
Date: Wed, 03 Jun 2026 22:58:53 +0000
Message-ID: <513799.rc3352398597@nixpkgs.nixlore.dev>
In-Reply-To: <513799.patch.2b0b15e10c9e@nixpkgs.nixlore.dev>
References: <513799@nixpkgs.nixlore.dev> <513799.patch.2b0b15e10c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513799#discussion_r3352398597
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libre-caslon/package.nix b/pkgs/by-name/li/libre-caslon/package.nix
> @@ -13,38 +14,38 @@ stdenv.mkDerivation rec {
> [...]
>    outputHashAlgo = "sha256";
>    outputHashMode = "recursive";
> -  outputHash = "05aajwny99yqzn1nnq1blx6h7rl54x056y12hyawfbigkzxhscns";
> +  outputHash = "sha256-hIfkLzUzpiWN6Z+L7RZqX0+h8e6RFbmQ3kRXGe3uxjw=";
>  
>    meta = {
>      description = "Caslon fonts based on hand-lettered American Caslons of 1960s";
>      homepage = "http://www.impallari.com/librecaslon";

not working anymore
