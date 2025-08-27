From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwdsphinx: init at 2.0.3
Date: Wed, 27 Aug 2025 04:20:03 +0000
Message-ID: <437378.rc2302796248@nixpkgs.nixlore.dev>
In-Reply-To: <437378.patch.e986605cacbf@nixpkgs.nixlore.dev>
References: <437378@nixpkgs.nixlore.dev> <437378.patch.e986605cacbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437378#discussion_r2302796248
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pw/pwdsphinx/package.nix b/pkgs/by-name/pw/pwdsphinx/package.nix
> @@ -0,0 +1,57 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +  writableTmpDirAsHomeHook,

unused arg?
