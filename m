From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lswmi: init at 1.2.0
Date: Mon, 18 Aug 2025 03:05:41 +0000
Message-ID: <429057.rc2281200495@nixpkgs.nixlore.dev>
In-Reply-To: <429057.patch.106f7cde7cc6@nixpkgs.nixlore.dev>
References: <429057@nixpkgs.nixlore.dev> <429057.patch.106f7cde7cc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429057#discussion_r2281200495
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lswmi/package.nix b/pkgs/by-name/ls/lswmi/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "lswmi";
> +  version = "1.2.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {

fetchFromGitHub is preferred unless there's a compelling reason, in which case add a comment
