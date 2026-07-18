From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cline: init at 3.0.44
Date: Sat, 18 Jul 2026 19:07:38 +0000
Message-ID: <543246.rc3609000916@nixpkgs.nixlore.dev>
In-Reply-To: <543246.patch.0edbe3e2afa9@nixpkgs.nixlore.dev>
References: <543246@nixpkgs.nixlore.dev> <543246.patch.0edbe3e2afa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543246#discussion_r3609000916
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cline/package.nix b/pkgs/by-name/cl/cline/package.nix
> @@ -0,0 +1,115 @@
> +# NOTE: Use the update script to bump the version and hashes:
> +# ```sh
> +# ./pkgs/by-name/cl/cline/update.sh
> +# ```

I think this isn't necessary, most of the time @r-ryantm will make version upgrades, and people know to use `nix-update -u`, or use the `passthru.updateScript`.
