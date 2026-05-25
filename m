From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-hub: init at 2.12.2
Date: Mon, 25 May 2026 23:10:32 +0000
Message-ID: <524225.rc3300270112@nixpkgs.nixlore.dev>
In-Reply-To: <524225.patch.a89bc30a9c73@nixpkgs.nixlore.dev>
References: <524225@nixpkgs.nixlore.dev> <524225.patch.a89bc30a9c73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524225#discussion_r3300270112
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-hub/package.nix b/pkgs/by-name/an/antigravity-hub/package.nix
> @@ -0,0 +1,185 @@
> [...]
> +    homepage = "https://antigravity.google";
> +    license = licenses.unfree;
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];
> +    mainProgram = "antigravity";
> +    maintainers = with maintainers; [ ];

We do not recommend adding new packages without any maintainer. Are you willing to add yourself as a maintainer? You will need to follow the step to declare yourself within the maintainers/maintainer-list.nix
