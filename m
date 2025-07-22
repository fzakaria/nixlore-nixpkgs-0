From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.solarman: init at 1.5.1
Date: Tue, 22 Jul 2025 19:37:14 +0000
Message-ID: <427419.rc2223669835@nixpkgs.nixlore.dev>
In-Reply-To: <427419.patch.65a423451e88@nixpkgs.nixlore.dev>
References: <427419@nixpkgs.nixlore.dev> <427419.patch.65a423451e88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427419#discussion_r2223669835
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysolarmanv5/default.nix b/pkgs/development/python-modules/pysolarmanv5/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "pysolarmanv5" ];
> +
> +  meta = {
> +    description = "Python module to interact with Solarman Data Logging Sticks";
> +    changelog = "https://github.com/jmccrohan/pysolarmanv5/blob/main/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/jmccrohan/pysolarmanv5/blob/${src.tag}/CHANGELOG.md";
```
