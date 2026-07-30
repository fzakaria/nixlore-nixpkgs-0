From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.meta.getDarwinApp{,'}: init
Date: Thu, 30 Jul 2026 10:09:34 +0000
Message-ID: <539500.rc3681832456@nixpkgs.nixlore.dev>
In-Reply-To: <539500.patch.2c2686cbbed0@nixpkgs.nixlore.dev>
References: <539500@nixpkgs.nixlore.dev> <539500.patch.2c2686cbbed0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539500#discussion_r3681832456
X-GitHub-Login: alyssais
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

This commit doesn't look right. It should be squashed into the first one, maybe?  Or if you do intend to add `getDarwinApp` in a separate commit to `getDarwinApp'`, your commits should be fixed to actually do that.
