From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kibot: init at 1.8.5
Date: Fri, 10 Apr 2026 19:01:13 +0000
Message-ID: <505852.rc3066223482@nixpkgs.nixlore.dev>
In-Reply-To: <505852.patch.7ec39c1e781e@nixpkgs.nixlore.dev>
References: <505852@nixpkgs.nixlore.dev> <505852.patch.7ec39c1e781e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505852#discussion_r3066223482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/error-helper/default.nix b/pkgs/development/python-modules/error-helper/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  dependencies = [
> +    hatchling
> +  ];
> +
> +  pythonImportsCheck = [ "error_helper" ];
> +
> +  meta = {
> +    description = "Minimalistic python module which helps you print colorful messages for CLI tools.";

```suggestion
    description = "Minimalistic python module which helps you print colorful messages for CLI tools";
```
