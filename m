From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pana: init at 0.23.10
Date: Tue, 24 Feb 2026 02:13:13 +0000
Message-ID: <491086.rc2844084230@nixpkgs.nixlore.dev>
In-Reply-To: <491086.patch.888f99c271da@nixpkgs.nixlore.dev>
References: <491086@nixpkgs.nixlore.dev> <491086.patch.888f99c271da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491086#discussion_r2844084230
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pana/update.nix b/pkgs/by-name/pa/pana/update.nix
> @@ -0,0 +1,60 @@
> [...]
> +      fi
> +
> +      # Convert to JSON
> +      yq -o=json . pubspec.lock > "$package_dir/pubspec.lock.json"
> +    }
> +
> +    main() {
> +      version=$(get_version)

https://github.com/NixOS/nixpkgs/blob/2d92cb8d5eb7bd81f5edd5011daddb1fba2ca79c/pkgs/README.md?plain=1#L1014
