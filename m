From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle-unwrapped: 8.14.4 -> 9.4.1
Date: Mon, 02 Feb 2026 20:38:10 +0000
Message-ID: <472402.rc2756054481@nixpkgs.nixlore.dev>
In-Reply-To: <472402.patch.c943d9d0c97e@nixpkgs.nixlore.dev>
References: <472402@nixpkgs.nixlore.dev> <472402.patch.c943d9d0c97e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472402#discussion_r2756054481
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -369,8 +369,8 @@ rec {
>      defaultJava = jdk21;
>    };
>    gradle_8 = mkGradle {
> -    version = "8.14.4";
> -    hash = "sha256-8XcSmKcPbbWina9iN4xOGKF/wzybprFDYuDN9AYQOA0=";
> +    version = "9.3.1";

❌ this should update gradle_9 not gradle_8
