From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: modernize package
Date: Fri, 16 Oct 2026 12:09:04 +0000
Message-ID: <560431.rc4294489165@nixpkgs.nixlore.dev>
In-Reply-To: <560431.r5547547372@nixpkgs.nixlore.dev>
References: <560431@nixpkgs.nixlore.dev> <560431.r5547547372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560431#discussion_r4294489165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/moonshine.nix b/nixos/tests/moonshine.nix
> @@ -0,0 +1,101 @@
> [...]
> +      package = pkgs.symlinkJoin {
> +        name = "moonshine-test";
> +        paths = [
> +          server
> +          (pkgs.writeTextDir "share/vulkan/implicit_layer.d/VkLayer_moonshine_wsi.json" "{}")
> +        ];
> +        meta.mainProgram = "moonshine";
> +      };

Are we even testing the module at this point?
