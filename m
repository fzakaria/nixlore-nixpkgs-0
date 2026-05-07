From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages: add more vacuum-map-parser-*
Date: Thu, 07 May 2026 16:24:30 +0000
Message-ID: <485498.rc3203020225@nixpkgs.nixlore.dev>
In-Reply-To: <485498.patch.a5ddc8a904eb@nixpkgs.nixlore.dev>
References: <485498@nixpkgs.nixlore.dev> <485498.patch.a5ddc8a904eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485498#discussion_r3203020225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vacuum-map-parser-ijai/default.nix b/pkgs/development/python-modules/vacuum-map-parser-ijai/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  version = "0.1.0";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "maksp86";
> +    repo = "Python-package-${pname}";

```suggestion
    repo = "Python-package-vacuum-map-parser-ijai";
```
