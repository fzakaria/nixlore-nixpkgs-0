From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luarocks-packages.csv: constrain several packages to lua 5.1 version
Date: Tue, 13 Jan 2026 14:30:44 +0000
Message-ID: <479690.rc2686683499@nixpkgs.nixlore.dev>
In-Reply-To: <479690.rc2686653697@nixpkgs.nixlore.dev>
References: <479690@nixpkgs.nixlore.dev> <479690.rc2686653697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479690#discussion_r2686683499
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

> ok I pinned the teal-language-server in the csv file since the update was breaking it as well.

This is also the package that is technically broken, I believe.. I think @mrcjkb said the current version doesn't work when he was experimenting with it. If someone is interested in using it, it will need to be updated eventually.
