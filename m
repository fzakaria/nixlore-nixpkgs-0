From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynauty: init at 2.8.8.1
Date: Tue, 11 Aug 2026 02:05:41 +0000
Message-ID: <538068.rc3754771652@nixpkgs.nixlore.dev>
In-Reply-To: <538068.rc3611511289@nixpkgs.nixlore.dev>
References: <538068@nixpkgs.nixlore.dev> <538068.rc3611511289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538068#discussion_r3754771652
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynauty/default.nix b/pkgs/development/python-modules/pynauty/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  setuptools,
> +  wheel,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pynauty";
> +  version = "2.8.8.1";
> +  pyproject = true;

This is marked as resolved even though `__structuredAttrs = true;` was not added. Intentional?
