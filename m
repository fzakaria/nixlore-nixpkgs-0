From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webdev: init at 3.8.1
Date: Tue, 21 Apr 2026 00:58:28 +0000
Message-ID: <491088.rc3114445197@nixpkgs.nixlore.dev>
In-Reply-To: <491088.rc2893220644@nixpkgs.nixlore.dev>
References: <491088@nixpkgs.nixlore.dev> <491088.rc2893220644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491088#discussion_r3114445197
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webdev/package.nix b/pkgs/by-name/we/webdev/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    mainProgram = "webdev";
> +    homepage = "https://dart.dev/tools/webdev";
> +    description = "A command-line tool for developing and deploying web applications with Dart.";
> +    longDescription = ''
> +      A CLI for Dart web development. Provides an easy and consistent set of features for users and tools to build and deploy web applications with Dart.
> +    '';
> +    changelog = "https://pub.dev/packages/webdev/changelog#${
> +      lib.replaceStrings [ "." ] [ "" ] version

Done
