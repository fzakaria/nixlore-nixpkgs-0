From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/comfyui: add dataDir option
Date: Sun, 16 Aug 2026 12:40:02 +0000
Message-ID: <553291.rc3791762088@nixpkgs.nixlore.dev>
In-Reply-To: <553291.patch.ae28c254da18@nixpkgs.nixlore.dev>
References: <553291@nixpkgs.nixlore.dev> <553291.patch.ae28c254da18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553291#discussion_r3791762088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -21,6 +25,19 @@ in
> [...]
> +        default = "/var/lib/comfyui";
> +        example = "/srv/comfyui";
> +        description = ''
> +          Directory holding ComfyUI's state: models, custom nodes, inputs, outputs and the database.
> +
> +          The default is the unit's `StateDirectory`. Any other directory is created by
> +          systemd-tmpfiles and bind-mounted into the unit, which is otherwise confined to
> +          `/var/lib/comfyui`. Existing state is not migrated, move it yourself.

```suggestion
          `/var/lib/comfyui`. Existing state is not migrated, you need to move it yourself.
```
