From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luarocks-packages.csv: constrain several packages to lua 5.1 version
Date: Tue, 13 Jan 2026 14:23:57 +0000
Message-ID: <479690.rc2686653697@nixpkgs.nixlore.dev>
In-Reply-To: <479690.patch.8a6aa37b5fa3@nixpkgs.nixlore.dev>
References: <479690@nixpkgs.nixlore.dev> <479690.patch.8a6aa37b5fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479690#discussion_r2686653697
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -1081,17 +1081,17 @@ final: prev: {
> [...]
>          }).outPath;
>        src = fetchFromGitHub {
>          owner = "kmarius";
>          repo = "jsregexp";
> -        rev = "v0.0.7";
> -        hash = "sha256-aXRGmo6w7jgKlR2BwKhbFGHC0mOTwHfYsh+lvqNuFtQ=";
> +        rev = "v0.1.0";
> +        hash = "sha256-xSj51if6O+GjFZ7B7t8jLJIImsseyFHQj+HJ27Tpz88=";

Been reverting this one, too.. I think it breaks another plugin's expectations atm and it's only used in tree by one other.
