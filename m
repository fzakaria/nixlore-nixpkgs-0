From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ibind: init at 0.1.22
Date: Sat, 07 Mar 2026 12:12:16 +0000
Message-ID: <492576.rc2899594846@nixpkgs.nixlore.dev>
In-Reply-To: <492576.patch.017e3f6b38ca@nixpkgs.nixlore.dev>
References: <492576@nixpkgs.nixlore.dev> <492576.patch.017e3f6b38ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492576#discussion_r2899594846
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibind/default.nix b/pkgs/development/python-modules/ibind/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ];
> +
> +  pythonRelaxDeps = [
> +    "requests"
> +    "websocket-client"
> +  ];
> +
> +  doCheck = true;

```suggestion

```
I don't think you need to set this once you have pytestCheckHook
See :
- https://nixos.org/manual/nixpkgs/stable/#using-pytestcheckhook
- https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-function
