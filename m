From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Wed, 19 Nov 2025 19:24:46 +0000
Message-ID: <463237.rc2543275804@nixpkgs.nixlore.dev>
In-Reply-To: <463237@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2543275804
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    extra-cmake-modules
> +    jdk17
> +    stripJavaArchivesHook
> +  ];
> +
> +  buildInputs = [
> +    cmark
> +    ghc_filesystem

Upstream has dropped this dependency, why is it here? https://github.com/Project-Tick/ProjT-Launcher/commit/c430b666578f9c2250d0814f7ea9d50eed9a2ca3
