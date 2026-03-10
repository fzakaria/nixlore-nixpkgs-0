From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shinestacker: init at 1.16.2
Date: Tue, 10 Mar 2026 19:56:17 +0000
Message-ID: <498415.rc2914110197@nixpkgs.nixlore.dev>
In-Reply-To: <498415.patch.524ff2f7c6e0@nixpkgs.nixlore.dev>
References: <498415@nixpkgs.nixlore.dev> <498415.patch.524ff2f7c6e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498415#discussion_r2914110197
X-GitHub-Login: ibizaman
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

Can’t finalAttrs be used here too? I know rec is deprecated when that alternative is possible.
