From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Thu, 07 May 2026 18:08:49 +0000
Message-ID: <514876.rc3203712191@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3197405585@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3197405585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3203712191
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/topcom/package.nix b/pkgs/by-name/to/topcom/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  gmpxx,
> +  libtool,
> +
> +  programPrefix ? "topcom-",
> +}:
> +let
> +  version = "1.1.2";
> +  versionUrl = builtins.replaceStrings [ "." "c" ] [ "_" "_gamma" ] "${version}";

There was a `v1.2.0c`, but there were some build problems and I thought once they were addressed, it might be better to use.  Stable is best, though.
