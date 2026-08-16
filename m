From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/comfyui: add dataDir option
Date: Sun, 16 Aug 2026 12:40:14 +0000
Message-ID: <553291.rc3791762347@nixpkgs.nixlore.dev>
In-Reply-To: <553291.patch.ae28c254da18@nixpkgs.nixlore.dev>
References: <553291@nixpkgs.nixlore.dev> <553291.patch.ae28c254da18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553291#discussion_r3791762347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -63,15 +80,25 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> +    # taken from the unit rather than spelled out, so both branches agree on the owner:
> +    # StateDirectory= follows User= by itself, this rule has to be told

```suggestion
```
