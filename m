From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] project-graph: 3.0.7 -> 3.0.8
Date: Tue, 09 Jun 2026 20:29:01 +0000
Message-ID: <527094.rc3383651094@nixpkgs.nixlore.dev>
In-Reply-To: <527094.patch.79d37421dc62@nixpkgs.nixlore.dev>
References: <527094@nixpkgs.nixlore.dev> <527094.patch.79d37421dc62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527094#discussion_r3383651094
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/project-graph/package.nix b/pkgs/by-name/pr/project-graph/package.nix
> @@ -64,20 +77,26 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      pkg-config
>      jq
>      wrapGAppsHook4
> +    qt6.wrapQtAppsHook

We must disable the qt wrapper and add the args from it to gappsWrapperArgs
