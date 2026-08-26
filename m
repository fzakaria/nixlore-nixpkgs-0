From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdrive: init at 4.0.4
Date: Wed, 26 Aug 2026 00:18:52 +0000
Message-ID: <536261.rc3858630790@nixpkgs.nixlore.dev>
In-Reply-To: <536261.rc3650453380@nixpkgs.nixlore.dev>
References: <536261@nixpkgs.nixlore.dev> <536261.rc3650453380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536261#discussion_r3858630790
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kd/kdrive/package.nix b/pkgs/by-name/kd/kdrive/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +  xxhash,
> +  zlib,
> +}:
> +
> +let
> +  # This is required because kdrive needs the log4cplusConfig.cmake file, which is only generated when built with cmake.
> +  # Since log4cplus is built with make in nixpkgs, we rebuild it with cmake.
> +  log4cplus-cmake = log4cplus.overrideAttrs (old: {

Ok, I'll make this happen in another PR.
