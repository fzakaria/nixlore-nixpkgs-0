From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shinestacker: init at 1.16.2
Date: Sat, 14 Mar 2026 04:42:35 +0000
Message-ID: <498415.rc2934685879@nixpkgs.nixlore.dev>
In-Reply-To: <498415.rc2914110197@nixpkgs.nixlore.dev>
References: <498415@nixpkgs.nixlore.dev> <498415.rc2914110197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498415#discussion_r2934685879
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psdtags/default.nix b/pkgs/development/python-modules/psdtags/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  setuptools,
> +  numpy,
> +  imagecodecs,
> +  matplotlib,
> +  tifffile,
> +}:
> +
> +buildPythonPackage rec {

Yes it can and now it does :D
