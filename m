From: "ricardomaps" <ricardomaps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leet-helix: init at 0.2.3-unstable-2026-02-24
Date: Tue, 24 Feb 2026 15:15:29 +0000
Message-ID: <492301.rc2847781546@nixpkgs.nixlore.dev>
In-Reply-To: <492301.rc2844233853@nixpkgs.nixlore.dev>
References: <492301@nixpkgs.nixlore.dev> <492301.rc2844233853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492301#discussion_r2847781546
X-GitHub-Login: ricardomaps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leet-helix/package.nix b/pkgs/by-name/le/leet-helix/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    export HOME=$(mktemp -d)
> +  '';
> +
> +  doCheck = true;
> +
> +  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=HEAD" ]; };

Ok, I changed the version format as you suggested and bumped it to the latest commit
