From: "implr" <implr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltfs: init at 2.4.9.1-10524
Date: Fri, 11 Dec 2026 00:26:15 +0000
Message-ID: <509379.rc4881354072@nixpkgs.nixlore.dev>
In-Reply-To: <509379.rc3790001340@nixpkgs.nixlore.dev>
References: <509379@nixpkgs.nixlore.dev> <509379.rc3790001340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509379#discussion_r4881354072
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/ltfs/package.nix b/pkgs/by-name/lt/ltfs/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    autoconf
> +    automake
> +    autoreconfHook
> +    icu78
> +    libtool

n/a, switched to cmake.
