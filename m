From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] entangled: init at 2.4.3
Date: Sun, 16 Aug 2026 12:27:30 +0000
Message-ID: <540045.rc3791740566@nixpkgs.nixlore.dev>
In-Reply-To: <540045.patch.dd761b1034bc@nixpkgs.nixlore.dev>
References: <540045@nixpkgs.nixlore.dev> <540045.patch.dd761b1034bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540045#discussion_r3791740566
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/repl-session/default.nix b/pkgs/development/python-modules/repl-session/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +buildPythonPackage (finalAttrs: {
> +  pname = "repl-session";
> +  version = "0.2.0";
> +  pyproject = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchPypi {
> +    pname = "repl_session";

We usually prefer the primary source over pypi has that is easier to work with and more secure
