From: "LovesTha" <LovesTha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: Enable git LFS for pulling the images
Date: Mon, 15 Jun 2026 23:24:58 +0000
Message-ID: <531849.rc3417155193@nixpkgs.nixlore.dev>
In-Reply-To: <531849.rc3414677363@nixpkgs.nixlore.dev>
References: <531849@nixpkgs.nixlore.dev> <531849.rc3414677363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531849#discussion_r3417155193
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

I hadn't actually checked out the repo until I had to change the commit message :)

But as I now have, that was easy enough to do.

Bothering to deploy that version, that can wait on the next unstable build :)

I have checked the files in the source are good now:

https://github.com/user-attachments/assets/61c66b7e-1a5d-46b5-bdcb-eb5035bf981d

Which should be plenty of verification that the change is good.
