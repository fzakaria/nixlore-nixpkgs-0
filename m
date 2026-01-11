From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argonaut: init at 2.14.1
Date: Sun, 11 Jan 2026 17:53:53 +0000
Message-ID: <474068.rc2679980750@nixpkgs.nixlore.dev>
In-Reply-To: <474068.rc2679611692@nixpkgs.nixlore.dev>
References: <474068@nixpkgs.nixlore.dev> <474068.rc2679611692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474068#discussion_r2679980750
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argonaut/package.nix b/pkgs/by-name/ar/argonaut/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    homepage = "https://github.com/darksworm/argonaut";
> +    changelog = " https://github.com/darksworm/argonaut/releases/tag/v ${finalAttrs.version}";
> +    license = licenses.gpl3Only;
> +    mainProgram = "argonaut";
> +    maintainers = with lib.maintainers; [
> +      ehrenschwan-gh
> +    ];
> +  };

I see this was updated in 3d4d746b27d3b0922fbdcc15d67bdd4bab6d9c3b. Please squash that commit into your previous so there are exactly 2 commits in this PR, one for the maintainer list and one for the package init.
