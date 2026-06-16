From: "LovesTha" <LovesTha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: Enable git LFS for pulling the images
Date: Tue, 16 Jun 2026 00:20:28 +0000
Message-ID: <531849.rc3417348066@nixpkgs.nixlore.dev>
In-Reply-To: <531849.rc3414677363@nixpkgs.nixlore.dev>
References: <531849@nixpkgs.nixlore.dev> <531849.rc3414677363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531849#discussion_r3417348066
X-GitHub-Login: LovesTha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chhoto-url/package.nix b/pkgs/by-name/ch/chhoto-url/package.nix
> @@ -15,6 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      repo = "chhoto-url";
>      tag = finalAttrs.version;
>      hash = "sha256-B6bMuy/EEveYtQtGBO5CNeEUlPK8eQ412k+SwlRPm2M=";
> +    fetchLFS = true;

And better when I actually push that change :)
