From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plowshare: upgrade spidermonkey dependency; modernize
Date: Wed, 27 Aug 2025 18:45:05 +0000
Message-ID: <437494.rc2305016544@nixpkgs.nixlore.dev>
In-Reply-To: <437494.patch.abd9ac8e7c31@nixpkgs.nixlore.dev>
References: <437494@nixpkgs.nixlore.dev> <437494.patch.abd9ac8e7c31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437494#discussion_r2305016544
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plowshare/package.nix b/pkgs/by-name/pl/plowshare/package.nix
> @@ -32,16 +32,15 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
>    meta = {
> -    description = ''
> -      A command-line download/upload tool for popular file sharing websites
> -    '';
> +    description = "Command-line download/upload tool for popular file sharing websites";
> +    homepage = "https://github.com/mcrapet/plowshare";

could add the changelog https://github.com/mcrapet/plowshare/blob/master/CHANGELOG
