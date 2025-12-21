From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libparse-python: init at 0-unstable-2025-12-15
Date: Sun, 21 Dec 2025 10:09:57 +0000
Message-ID: <471693.rc2637725216@nixpkgs.nixlore.dev>
In-Reply-To: <471693.rc2637630205@nixpkgs.nixlore.dev>
References: <471693@nixpkgs.nixlore.dev> <471693.rc2637630205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471693#discussion_r2637725216
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libparse-python/package.nix b/pkgs/development/python-modules/libparse-python/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "libparse" ];
> +
> +  meta = {
> +    description = "A Python library for parsing Yosys output for LibreLane";

Somehow that got lost in the merge. Pushed now. Thanks.
