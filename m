From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.logfire: init at 4.6.0
Date: Tue, 27 Jan 2026 04:59:07 +0000
Message-ID: <483105.rc2730255193@nixpkgs.nixlore.dev>
In-Reply-To: <483105.rc2723332925@nixpkgs.nixlore.dev>
References: <483105@nixpkgs.nixlore.dev> <483105.rc2723332925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483105#discussion_r2730255193
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastapi-versionizer/default.nix b/pkgs/development/python-modules/fastapi-versionizer/default.nix
> @@ -0,0 +1,58 @@
> +{
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  lib,

I dislike hoisting `lib` like that. I don't see a good reason to break alphabetical ordering for it.
