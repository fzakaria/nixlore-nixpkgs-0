From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocq-mcp: init at 0.3.1-unstable-2026-07-21; python3Packages.pytanque: init at 0.2.2
Date: Thu, 16 Jul 2026 23:03:52 +0000
Message-ID: <542647.rc3599412867@nixpkgs.nixlore.dev>
In-Reply-To: <542647.patch.7cbc850a16e2@nixpkgs.nixlore.dev>
References: <542647@nixpkgs.nixlore.dev> <542647.patch.7cbc850a16e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542647#discussion_r3599412867
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytanque/default.nix b/pkgs/development/python-modules/pytanque/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "pytanque";
> +  version = "0.2.2";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.10";

```suggestion

```
This is superfluous, there's no Python 3.10 at this rev of Nixpkgs to worry about. All the models still seem compelled to add these.
