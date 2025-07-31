From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.snapshot-restore-py: init at 1.0.0; python3Packages.awslambdaric: 3.0.0 -> 3.1.1
Date: Thu, 31 Jul 2025 23:28:25 +0000
Message-ID: <429949.rc2246566219@nixpkgs.nixlore.dev>
In-Reply-To: <429949.patch.e1d41aa50377@nixpkgs.nixlore.dev>
References: <429949@nixpkgs.nixlore.dev> <429949.patch.e1d41aa50377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429949#discussion_r2246566219
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snapshot-restore-py/default.nix b/pkgs/development/python-modules/snapshot-restore-py/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  nativeBuildInputs = [ setuptools ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "snapshot_restore_py" ];
> +
> +  meta = with lib; {

remove with lib; as it increases eval times
