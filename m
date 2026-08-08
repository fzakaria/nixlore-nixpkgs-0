From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sat, 08 Aug 2026 18:00:45 +0000
Message-ID: <550095.rc3741261604@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.053297ca6f8f@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.053297ca6f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3741261604
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260808180045.k15YjIHVLl9RpciONKK4M5hlBZ35VvCxs39DPIXWPc8@z>

> diff --git a/nixos/tests/comfyui.nix b/nixos/tests/comfyui.nix
> @@ -0,0 +1,134 @@
> [...]
> +      NODE_CLASS_MAPPINGS = {}
> +      WEB_DIRECTORY = "js"
> +      EOF
> +            echo "console.log('fake')" > $out/js/fake.js
> +    '';
> +    passthru = {
> +      isComfyUICustomNode = true;
> +      comfyui.installName = "Fake-Custom-Node";

```suggestion
      comfyui = {
        isCustomNode = true;
        installName = "Fake-Custom-Node";
      };
```
