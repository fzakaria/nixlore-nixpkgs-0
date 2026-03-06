From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webdev: init at 3.8.1
Date: Fri, 06 Mar 2026 01:20:40 +0000
Message-ID: <491088.rc2893224505@nixpkgs.nixlore.dev>
In-Reply-To: <491088.patch.96471db37dd3@nixpkgs.nixlore.dev>
References: <491088@nixpkgs.nixlore.dev> <491088.patch.96471db37dd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491088#discussion_r2893224505
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webdev/update.nix b/pkgs/by-name/we/webdev/update.nix
> @@ -0,0 +1,64 @@
> [...]
> +        dart pub get
> +      fi
> +
> +      # Convert to JSON
> +      yq -o=json . pubspec.lock > "${packageDir}/pubspec.lock.json"
> +    }
> +
> +    main

We don't need an extra main function, just write the commands out here
