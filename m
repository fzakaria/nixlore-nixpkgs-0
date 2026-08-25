From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ib-async: init at 2.1.0, aeventkit: init at 2.1.0
Date: Tue, 25 Aug 2026 23:07:31 +0000
Message-ID: <554478.rc3858246121@nixpkgs.nixlore.dev>
In-Reply-To: <554478.patch.7dfd6f925c99@nixpkgs.nixlore.dev>
References: <554478@nixpkgs.nixlore.dev> <554478.patch.7dfd6f925c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554478#discussion_r3858246121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aeventkit/default.nix b/pkgs/development/python-modules/aeventkit/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "aeventkit";
> +  version = "2.1.0";
> +  format = "pyproject";
> +
> +  src = fetchPypi {

Please fetch from github to run the tests https://github.com/ib-api-reloaded/eventkit/tree/main/tests
