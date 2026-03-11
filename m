From: "epetousis" <epetousis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] booklore: init at 1.18.5, nixos/booklore: init module, nixos/tests/booklore: init tests
Date: Wed, 11 Mar 2026 10:30:56 +0000
Message-ID: <425872.rc2917403768@nixpkgs.nixlore.dev>
In-Reply-To: <425872.patch.247baec32e57@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev> <425872.patch.247baec32e57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872#discussion_r2917403768
X-GitHub-Login: epetousis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/booklore/package.nix b/pkgs/by-name/bo/booklore/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +      cp -r dist/booklore/browser $out
> +
> +      runHook postInstall
> +    '';
> +  };
> +
> +  gradle = gradle_8.override { java = openjdk21; };

FYI, [upstream is now on Java 25 and Gradle 9 as of v2.0.0.](https://github.com/booklore-app/booklore/commit/108d94c0f710b0be860d3b819f8aa66b715d51ea)
