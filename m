From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: 0.29.1 -> 0.31.1
Date: Wed, 04 Mar 2026 15:26:15 +0000
Message-ID: <494791.rc2884434119@nixpkgs.nixlore.dev>
In-Reply-To: <494791.patch.c1eb08d0eb17@nixpkgs.nixlore.dev>
References: <494791@nixpkgs.nixlore.dev> <494791.patch.c1eb08d0eb17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494791#discussion_r2884434119
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
> @@ -52,11 +54,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  #           - https://download.jetbrains.com/idea/ideaIC-2025.2.3-aarch64.tar.gz
> +  #           - https://download.jetbrains.com/idea/ideaIC-2025.2.3.aarch64.tar.gz
> +  #           - https://download.jetbrains.com/idea/2025.2.3/ideaIC-2025.2.3-aarch64.tar.gz
> +  #           - https://download.jetbrains.com/idea/2025.2.3/ideaIC-2025.2.3.aarch64.tar.gz
> +  #           - https://cache-redirector.jetbrains.com/www.jetbrains.com/intellij-repository/releases/idea/ideaIC/2025.2.3/ideaIC-2025.2.3.pom
> +  #           - https://cache-redirector.jetbrains.com/www.jetbrains.com/intellij-repository/snapshots/idea/ideaIC/2025.2.3/ideaIC-2025.2.3.pom
> +  #           - https://cache-redirector.jetbrains.com/intellij-dependencies/idea/ideaIC/2025.2.3/ideaIC-2025.2.3.pom
> +  #           - https://cache-redirector.jetbrains.com/plugins.jetbrains.com/maven/idea/ideaIC/2025.2.3/ideaIC-2025.2.3.pom

Might be a bit much to write out the entire error message here. Just `On aarch64-darwin, no artifact for idea:ideaIC:2025.2.3 is available` suffices IMHO.
