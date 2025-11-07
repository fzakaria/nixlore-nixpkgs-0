From: "rszyma" <rszyma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pomatez: init at 1.9.0
Date: Fri, 07 Nov 2025 21:48:37 +0000
Message-ID: <455880.rc2505645340@nixpkgs.nixlore.dev>
In-Reply-To: <455880.rc2464114914@nixpkgs.nixlore.dev>
References: <455880@nixpkgs.nixlore.dev> <455880.rc2464114914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455880#discussion_r2505645340
X-GitHub-Login: rszyma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pomatez/package.nix b/pkgs/by-name/po/pomatez/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +      hash = "sha256-tmC82r7TzidXEK1i0jSWcuLa9QxgYIKjDLo3HTIbWbU=";
> +    };
> +    patches = [
> +      # It doesn't seem possible to disable it other than patching.
> +      ./0001-disable-auto-update.patch
> +      # The current lockfile doesn't work with yarn "--offline" flag.
> +      # The patch is just the diff after running `yarn install` on clean repo.
> +      ./0002-fixup-yarn-offline.patch

This is now merged upstream, but need to keep it around until next release.
