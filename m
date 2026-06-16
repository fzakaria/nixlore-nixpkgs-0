From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: move some hooks to pkgs/by-name
Date: Tue, 16 Jun 2026 08:22:51 +0000
Message-ID: <532125.rc3419179343@nixpkgs.nixlore.dev>
In-Reply-To: <532125.patch.258f97415d07@nixpkgs.nixlore.dev>
References: <532125@nixpkgs.nixlore.dev> <532125.patch.258f97415d07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532125#discussion_r3419179343
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoPatchelfHook/package.nix b/pkgs/by-name/au/autoPatchelfHook/package.nix
> @@ -0,0 +1,21 @@
> [...]
> +    auto-patchelf
> +    bintools
> +  ];
> +  substitutions = {
> +    hostPlatform = stdenv.hostPlatform.config;
> +  };
> +  meta = {
> +    maintainers = with lib.maintainers; [ layus ];

Oh it seems like i missed the meta.license on that one :o
