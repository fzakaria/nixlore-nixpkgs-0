From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flower: init at 0.0.1
Date: Thu, 09 Apr 2026 16:26:10 +0000
Message-ID: <492868.rc3059250994@nixpkgs.nixlore.dev>
In-Reply-To: <492868.rc2971266443@nixpkgs.nixlore.dev>
References: <492868@nixpkgs.nixlore.dev> <492868.rc2971266443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492868#discussion_r3059250994
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flower/package.nix b/pkgs/by-name/fl/flower/package.nix
> @@ -0,0 +1,146 @@
> [...]
> +  cmake,
> +  zlib,
> +  cacert,
> +}:
> +
> +let
> +  pname = "flower";
> +  version = "0.0.1";

If software is not versioned then it should use version `0-unstable-`with the date of the latest commit, see https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning
