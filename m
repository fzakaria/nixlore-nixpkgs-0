From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.adbutils: init at 2.12.0
Date: Fri, 29 May 2026 20:12:04 +0000
Message-ID: <525635.rc3326689151@nixpkgs.nixlore.dev>
In-Reply-To: <525635.patch.9f49d219bfcd@nixpkgs.nixlore.dev>
References: <525635@nixpkgs.nixlore.dev> <525635.patch.9f49d219bfcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525635#discussion_r3326689151
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adbutils/default.nix b/pkgs/development/python-modules/adbutils/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  dependencies = [
> +    pbr
> +    deprecation
> +    pillow
> +    requests
> +    retry2
> +  ];
> +

How about running the tests, provided by the project? https://github.com/openatx/adbutils/tree/master/tests
```suggestion
  nativeCheckInputs = [ pytestCheckHook ];
```
https://github.com/user-attachments/assets/0ad900aa-b5d7-4d74-82d8-876b91862ac3
