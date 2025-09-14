From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monado: use opencv with protobuf_21
Date: Sun, 14 Sep 2025 15:26:53 +0000
Message-ID: <442919.rc2347391668@nixpkgs.nixlore.dev>
In-Reply-To: <442919.patch.47ceddf63dcf@nixpkgs.nixlore.dev>
References: <442919@nixpkgs.nixlore.dev> <442919.patch.47ceddf63dcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442919#discussion_r2347391668
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
> @@ -62,7 +64,14 @@
>    serviceSupport ? true,
>    tracingSupport ? false,
>  }:
> -
> +let
> +  # For some reason latest protobuf causes a segfault during startup

Please include the version that was "latest" at the time of this commit, so that software archaeologist will have a fighting chance
