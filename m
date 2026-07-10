From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ed-odyssey-materials-helper: 3.7.0 -> 3.13.11
Date: Fri, 10 Jul 2026 16:18:30 +0000
Message-ID: <539010.rc3560392303@nixpkgs.nixlore.dev>
In-Reply-To: <539010.patch.77b27b0910c0@nixpkgs.nixlore.dev>
References: <539010@nixpkgs.nixlore.dev> <539010.patch.77b27b0910c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539010#discussion_r3560392303
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/fetch-deps.nix b/pkgs/development/tools/build-managers/gradle/fetch-deps.nix
> @@ -105,7 +105,7 @@ let
>          if !isSnapshot then
>            version
>          else
> -          builtins.head (builtins.match "(.*)-([^-]*)-([^-]*)" version) + "-SNAPSHOT";

@NixOS/java might wanna confirm this
