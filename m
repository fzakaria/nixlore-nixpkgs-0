From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sat, 08 Aug 2026 17:56:11 +0000
Message-ID: <550095.rc3741252836@nixpkgs.nixlore.dev>
In-Reply-To: <550095.r4889326639@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.r4889326639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3741252836
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/comfyui/custom-nodes/comfyui-manager/package.nix b/pkgs/servers/comfyui/custom-nodes/comfyui-manager/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  # Set `passthru.comfyui.installName` only when a node requires a specific directory name.
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    # customNodes contract: put the whole node source tree at the `$out` root
> +    # (so `$out/__init__.py` exists). fetchFromGitHub has no `.git`; `glob/`, `js/`,
> +    # `prestartup_script.py` etc. are all required by the repo-root `__init__.py` (WEB_DIRECTORY = "js").

```suggestion
```
