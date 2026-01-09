From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corretto25: init at 25.0.1.9.1
Date: Fri, 09 Jan 2026 12:24:20 +0000
Message-ID: <472392.rc2676003682@nixpkgs.nixlore.dev>
In-Reply-To: <472392.patch.cdce1070e8f3@nixpkgs.nixlore.dev>
References: <472392@nixpkgs.nixlore.dev> <472392.patch.cdce1070e8f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472392#discussion_r2676003682
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/corretto/25.nix b/pkgs/development/compilers/corretto/25.nix
> @@ -0,0 +1,41 @@
> +{
> +  fetchFromGitHub,
> +  gradle_8,

I think this needs to be built using Gradle 9. At the moment the build fails with `BUG! exception in phase 'semantic analysis' in source unit '_BuildScript_' Unsupported class file major version 69` (https://github.com/gradle/gradle/issues/35111)
