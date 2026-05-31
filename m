From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains-jdk: 25.0.2b329.72 -> 25.0.2b432.48
Date: Sun, 31 May 2026 07:15:06 +0000
Message-ID: <518078.rc3329851104@nixpkgs.nixlore.dev>
In-Reply-To: <518078.patch.16cc0e12732d@nixpkgs.nixlore.dev>
References: <518078@nixpkgs.nixlore.dev> <518078.patch.16cc0e12732d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518078#discussion_r3329851104
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
> @@ -32,17 +34,17 @@ callPackage ./common.nix
>      # cd jetbrainsruntime
>      # git tag --points-at [revision]
>      # Look for the line that starts with jbr-

If you're moving the `javaVersion` and `build` definitions up into the `let` bindings, this comment should go with them.
