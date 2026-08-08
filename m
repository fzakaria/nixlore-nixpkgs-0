From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sat, 08 Aug 2026 18:17:16 +0000
Message-ID: <550095.rc3741290895@nixpkgs.nixlore.dev>
In-Reply-To: <550095.r4889326639@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.r4889326639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3741290895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/comfyui.md b/nixos/modules/services/misc/comfyui.md
> @@ -0,0 +1,23 @@
> [...]
> +
> +- {option}`services.comfyui.models` fetches model files at build time and
> +  symlinks them into `/var/lib/comfyui/models/<installPath>/<name>`.
> +- {option}`services.comfyui.customNodes` symlinks custom node packages into
> +  `/var/lib/comfyui/custom_nodes/` and merges their
> +  `passthru.comfyui.pythonDeps` into ComfyUI's Python environment.
> +- {option}`services.comfyui.extraPackages` adds extra Python packages to
> +  ComfyUI's environment, typically for custom node dependencies.

Can we copy the examples from the option defaults to here, too, to make things easier to understand?
