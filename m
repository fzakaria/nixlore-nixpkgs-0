From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Sat, 14 Mar 2026 22:56:59 +0000
Message-ID: <493089.rc2935943524@nixpkgs.nixlore.dev>
In-Reply-To: <493089.patch.81de696839d7@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev> <493089.patch.81de696839d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#discussion_r2935943524
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/modal/default.nix b/pkgs/development/python-modules/modal/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +
> +  disabledTestPaths = [
> +    # Fail due to not finding /bin/bash
> +    "test/app_composition_test.py"
> +    "test/cli_shell_test.py"
> +    "test/cli_test.py"
> +    "test/container_test.py"
> +    "test/mounted_files_test.py"

Then the files should be patched to inject our `bash`'s path
