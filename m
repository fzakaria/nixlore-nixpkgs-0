From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution{,WithPlugins}: move to pkgs/by-name
Date: Wed, 26 Aug 2026 14:05:09 +0000
Message-ID: <556534.rc3863536588@nixpkgs.nixlore.dev>
In-Reply-To: <556534.patch.b07e33a3c21e@nixpkgs.nixlore.dev>
References: <556534@nixpkgs.nixlore.dev> <556534.patch.b07e33a3c21e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556534#discussion_r3863536588
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evolution/with-plugins.nix b/pkgs/by-name/ev/evolution/with-plugins.nix
> @@ -2,8 +2,13 @@
>    lib,
>    makeWrapper,
>    symlinkJoin,
> +  evolution,
>    evolution-data-server,
> -  plugins,
> +  evolution-ews,
> +  plugins ? [

I think it would maybe be best to rename this file to `with-plugins.nix` or something, so that it's immediately obvious that evolution isn't always wrapped, just when using `evolutionWithPlugins`?
