From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `http://` -> `https://` reverts
Date: Thu, 05 Mar 2026 13:31:48 +0000
Message-ID: <496887.rc2890025049@nixpkgs.nixlore.dev>
In-Reply-To: <496887.rc2890017676@nixpkgs.nixlore.dev>
References: <496887@nixpkgs.nixlore.dev> <496887.rc2890017676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496887#discussion_r2890025049
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/getopt/package.nix b/pkgs/by-name/ge/getopt/package.nix
> @@ -8,7 +8,7 @@ stdenv.mkDerivation (finalAttrs: {
>    pname = "getopt";
>    version = "1.1.6";
>    src = fetchurl {
> -    url = "https://frodo.looijaard.name/system/files/software/getopt/getopt-${finalAttrs.version}.tar.gz";
> +    url = "http://frodo.looijaard.name/system/files/software/getopt/getopt-${finalAttrs.version}.tar.gz";

Yeah, the website seems to be having problems right now. We might not need to actually revert this one, hard to tell with the website acting up.
