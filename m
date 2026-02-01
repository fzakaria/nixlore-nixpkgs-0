From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] languagetool: use minimal jre
Date: Sun, 01 Feb 2026 10:02:29 +0000
Message-ID: <483238.rc2750956514@nixpkgs.nixlore.dev>
In-Reply-To: <483238.rc2748559077@nixpkgs.nixlore.dev>
References: <483238@nixpkgs.nixlore.dev> <483238.rc2748559077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483238#discussion_r2750956514
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/languagetool/package.nix b/pkgs/by-name/la/languagetool/package.nix
> @@ -2,20 +2,34 @@
> [...]
> +in
>  stdenv.mkDerivation rec {
> -  pname = "LanguageTool";
> +  pname = "languagetool";
>    version = "6.6";
>  
>    src = fetchzip {
>      url = "https://www.languagetool.org/download/${pname}-${version}.zip";

I agree with these remarks as well, but let's keep in mind that this was not the initial scope of the PR.
