From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream-plugins-community: init at 2.3.3
Date: Sun, 03 May 2026 16:26:15 +0000
Message-ID: <510072.rc3178406755@nixpkgs.nixlore.dev>
In-Reply-To: <510072.rc3178395783@nixpkgs.nixlore.dev>
References: <510072@nixpkgs.nixlore.dev> <510072.rc3178395783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510072#discussion_r3178406755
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

Ah, can we do that now? Last time I did that for a Python package, the lint failed.
