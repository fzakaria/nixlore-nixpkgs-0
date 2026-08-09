From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.meta.getDarwinApp{,'}: init
Date: Sun, 09 Aug 2026 02:26:40 +0000
Message-ID: <539500.rc3742352886@nixpkgs.nixlore.dev>
In-Reply-To: <539500.rc3681832456@nixpkgs.nixlore.dev>
References: <539500@nixpkgs.nixlore.dev> <539500.rc3681832456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539500#discussion_r3742352886
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -663,7 +663,7 @@ rec {
>        || throw "lib.meta.getDarwinApp': The second argument is of type ${typeOf y}, but it should be a string instead.";
>      assert
>        match ".*/.*" y == null
> -      || throw "lib.meta.getDarwinApp': The second argument \"${y}\" is a nested path with a \"/\" character, but it should just be the name of the executable instead.";
> +      || throw "lib.meta.getDarwinApp': The second argument \"${y}\" is a nested path with a \"/\" character, but it should just be the name of the app instead.";

yeah sorry I think i messed up squashes
