From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] loops-server: init at 1.0.0-beta.14; nixos/loops-server: init
Date: Wed, 05 Aug 2026 09:14:27 +0000
Message-ID: <548899.rc3719375210@nixpkgs.nixlore.dev>
In-Reply-To: <548899.patch.62badd8edbf9@nixpkgs.nixlore.dev>
References: <548899@nixpkgs.nixlore.dev> <548899.patch.62badd8edbf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548899#discussion_r3719375210
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/loops-server/package.nix b/pkgs/by-name/lo/loops-server/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  fetchNpmDeps,
> +  npmHooks,
> +  nodejs,
> +  nix-update-script,
> +  nixosTests,
> +}:
> +
> +php.buildComposerProject2 (finalAttrs: {

need to set `__structuredAttrs`
