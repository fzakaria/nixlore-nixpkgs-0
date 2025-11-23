From: "sephalon" <sephalon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-credential-email: init at 5.5.2
Date: Sun, 23 Nov 2025 17:04:46 +0000
Message-ID: <457641.rc2554206521@nixpkgs.nixlore.dev>
In-Reply-To: <457641.rc2553766728@nixpkgs.nixlore.dev>
References: <457641@nixpkgs.nixlore.dev> <457641.rc2553766728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457641#discussion_r2554206521
X-GitHub-Login: sephalon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-credential-email/package.nix b/pkgs/by-name/gi/git-credential-email/package.nix
> @@ -0,0 +1,67 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +  withOpencv ? false,

OpenCV is an optional dependency for `git-protonmail` to automatically solve captchas. As the RPM package also only `Suggests` it, I have refrained from enabling it by default: https://github.com/AdityaGarg8/git-credential-email/blob/main/rpm/git-protonmail.spec#L35
