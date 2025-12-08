From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: Fix build with clang >= 21
Date: Mon, 08 Dec 2025 21:53:01 +0000
Message-ID: <468560.rc2600269311@nixpkgs.nixlore.dev>
In-Reply-To: <468560.patch.4f41c66aa45a@nixpkgs.nixlore.dev>
References: <468560@nixpkgs.nixlore.dev> <468560.patch.4f41c66aa45a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468560#discussion_r2600269311
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
> @@ -22,6 +22,7 @@
>    enableCrypt ? true,
>    libxcrypt ? null,
>    overrides ? config.perlPackageOverrides or (p: { }), # TODO: (self: super: {}) like in python
> +  gtfo ? false,

stray debugging? :)
