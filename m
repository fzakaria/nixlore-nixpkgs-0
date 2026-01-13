From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luarocks-packages.csv: constrain several packages to lua 5.1 version
Date: Tue, 13 Jan 2026 14:27:03 +0000
Message-ID: <479690.rc2686666941@nixpkgs.nixlore.dev>
In-Reply-To: <479690.rc2686653697@nixpkgs.nixlore.dev>
References: <479690@nixpkgs.nixlore.dev> <479690.rc2686653697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479690#discussion_r2686666941
X-GitHub-Login: teto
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

ok I pinned the teal-language-server in the csv file since the update was breaking it as well. I will pin this one as well so that the next person running the update is not annoyed by this.
