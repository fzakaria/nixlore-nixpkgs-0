From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asio: 1.36.0 -> 1.38.0
Date: Mon, 25 May 2026 09:18:26 +0000
Message-ID: <523871.rc3297214762@nixpkgs.nixlore.dev>
In-Reply-To: <523871.patch.a38ae4f554f1@nixpkgs.nixlore.dev>
References: <523871@nixpkgs.nixlore.dev> <523871.patch.a38ae4f554f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523871#discussion_r3297214762
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asio/package.nix b/pkgs/by-name/as/asio/package.nix
> @@ -23,11 +23,13 @@ stdenv.mkDerivation (finalAttrs: {
>          # Preserve 1.32.0 because some project depends on asio/io_service.hpp
>          "1.32.0" = "sha256-PBoa4OAOOmHas9wCutjz80rWXc3zGONntb9vTQk3FNY=";
>          "1.36.0" = "sha256-BhJpE5+t0WXsuQ5CtncU0P8Kf483uFoV+OGlFLc7TpQ=";

If we are not pinning 1.36.0, this can be removed, along with the package name of 1_36_0
