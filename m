From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Wed, 09 Dec 2026 18:58:39 +0000
Message-ID: <550095.rc4861984823@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.053297ca6f8f@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.053297ca6f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r4861984823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209185839.cJSlgUr8CaCTqROKoaaezOPXTS5-sU1cw66DQBFYgNE@z>

> diff --git a/nixos/tests/comfyui.nix b/nixos/tests/comfyui.nix
> @@ -0,0 +1,82 @@
> [...]
> +  pkgs,
> +  ...
> +}:
> +
> +let
> +  # A directory-style custom node with a Python dependency that is not part of
> +  # ComfyUI's own appDependencies.  This exercises the pythonDeps contract
> +  # without pretending that a fake node is a real upstream package.

```suggestion
```
