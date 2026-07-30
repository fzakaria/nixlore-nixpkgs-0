From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pywidevine: init at 1.9.0
Date: Thu, 30 Jul 2026 14:39:47 +0000
Message-ID: <547411.rc3683621495@nixpkgs.nixlore.dev>
In-Reply-To: <547411.patch.9c3b10882e67@nixpkgs.nixlore.dev>
References: <547411@nixpkgs.nixlore.dev> <547411.patch.9c3b10882e67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547411#discussion_r3683621495
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywidevine/default.nix b/pkgs/development/python-modules/pywidevine/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pywidevine";
> +  version = "1.9.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {

Upstream `pywidevine` requires Python >= 3.9. Please reflect this in the derivation to avoid attempting builds with older Python interpreters.
