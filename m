From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream-plugins-community: init at 2.3.3
Date: Sun, 03 May 2026 16:32:27 +0000
Message-ID: <510072.rc3178414148@nixpkgs.nixlore.dev>
In-Reply-To: <510072.rc3178395783@nixpkgs.nixlore.dev>
References: <510072@nixpkgs.nixlore.dev> <510072.rc3178395783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510072#discussion_r3178414148
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildstream-plugins-community/default.nix b/pkgs/development/python-modules/buildstream-plugins-community/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  fetchFromGitLab,
> +  gitUpdater,
> +  setuptools,
> +  setuptools-scm,
> +  buildstream,
> +}:
> +
> +buildPythonPackage rec {

Updated, and I also changed https://github.com/NixOS/nixpkgs/pull/510073 to use `finalAttrs` at the same time.
