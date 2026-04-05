From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnparser: init at 1.14.2
Date: Sun, 05 Apr 2026 19:20:06 +0000
Message-ID: <506869.rc3037248817@nixpkgs.nixlore.dev>
In-Reply-To: <506869.rc3037246967@nixpkgs.nixlore.dev>
References: <506869@nixpkgs.nixlore.dev> <506869.rc3037246967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506869#discussion_r3037248817
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnparser/package.nix b/pkgs/by-name/gn/gnparser/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,

Ah sorry! I should have noticed it.
