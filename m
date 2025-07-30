From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] windows.sdk: init at 17.14.9+36310.24.-july.2025-
Date: Wed, 30 Jul 2025 20:12:06 +0000
Message-ID: <429005.rc2243753913@nixpkgs.nixlore.dev>
In-Reply-To: <429005.rc2243544618@nixpkgs.nixlore.dev>
References: <429005@nixpkgs.nixlore.dev> <429005.rc2243544618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429005#discussion_r2243753913
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/msvcSdk/default.nix b/pkgs/os-specific/windows/msvcSdk/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +      echo "Fixing directory names..."
> +
> +      pushd "$out/Windows Kits/10"
> +      mv include Include
> +      mv lib Lib
> +      popd
> +
> +      echo "Fixed."

Yeah. This is an xwin bug.
