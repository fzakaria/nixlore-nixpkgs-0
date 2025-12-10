From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firefox: make variant librewolf
Date: Wed, 10 Dec 2025 00:17:28 +0000
Message-ID: <467398.rc2604760881@nixpkgs.nixlore.dev>
In-Reply-To: <467398.patch.9085e0f99a45@nixpkgs.nixlore.dev>
References: <467398@nixpkgs.nixlore.dev> <467398.patch.9085e0f99a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467398#discussion_r2604760881
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -210,7 +210,7 @@
>    ./programs/extra-container.nix
>    ./programs/fcast-receiver.nix
>    ./programs/feedbackd.nix
> -  ./programs/firefox.nix
> +  ./programs/firefox

```suggestion
  ./programs/firefox/default.nix
```
AFAIK `default.nix` is usually specified explicitly even though it isn't technically needed
