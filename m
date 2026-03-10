From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shinestacker: init at 1.16.2
Date: Tue, 10 Mar 2026 19:57:37 +0000
Message-ID: <498415.rc2914116744@nixpkgs.nixlore.dev>
In-Reply-To: <498415.patch.524ff2f7c6e0@nixpkgs.nixlore.dev>
References: <498415@nixpkgs.nixlore.dev> <498415.patch.524ff2f7c6e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498415#discussion_r2914116744
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psdtags/default.nix b/pkgs/development/python-modules/psdtags/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "psdtags";
> +  version = "2026.1.29";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;

IIRC it’s better to duplicate the pname here that way one can override it in the outer attrset while keeping the src working.
