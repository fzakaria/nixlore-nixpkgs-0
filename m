From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] languagetool: use minimal jre
Date: Sat, 31 Jan 2026 00:23:26 +0000
Message-ID: <483238.rc2748559077@nixpkgs.nixlore.dev>
In-Reply-To: <483238.patch.af661e1be5bb@nixpkgs.nixlore.dev>
References: <483238@nixpkgs.nixlore.dev> <483238.patch.af661e1be5bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483238#discussion_r2748559077
X-GitHub-Login: gepbird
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

Current one is a 404 plus it's an anti-pattern.
```suggestion
    url = "https://www.languagetool.org/download/LanguageTool-${version}.zip";
```
