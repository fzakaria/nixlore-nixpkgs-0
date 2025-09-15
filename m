From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-python-setup-py: init at 0.2.9
Date: Mon, 15 Sep 2025 03:16:15 +0000
Message-ID: <439269.rc2347794828@nixpkgs.nixlore.dev>
In-Reply-To: <439269.patch.8efd565fbea5@nixpkgs.nixlore.dev>
References: <439269@nixpkgs.nixlore.dev> <439269.patch.8efd565fbea5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439269#discussion_r2347794828
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-python-setup-py/default.nix b/pkgs/development/python-modules/colcon-python-setup-py/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  disabledTestPaths = [
> +    "test/test_flake8.py"
> +  ];
> +
> +  meta = {
> +    description = "Extension for colcon-core to support Python packages with the metadata in the setup.py file";
> +    homepage = "http://colcon.readthedocs.io/";

Must have missed this first time, but this can be https

```suggestion
    homepage = "https://colcon.readthedocs.io/";
```
