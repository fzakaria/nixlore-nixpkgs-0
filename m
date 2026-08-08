From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sat, 08 Aug 2026 17:59:55 +0000
Message-ID: <550095.rc3741260256@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.053297ca6f8f@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.053297ca6f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3741260256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260808175955.shyBqkrHuB_I_vT70-LeoJTBn2up0owfstx-nlDRkbI@z>

> diff --git a/nixos/tests/comfyui.nix b/nixos/tests/comfyui.nix
> @@ -0,0 +1,134 @@
> [...]
> +    version = "0.0.1";
> +    src = pkgs.runCommand "fake-node-src" { } ''
> +            mkdir -p $out/js
> +            cat > $out/__init__.py <<EOF
> +      NODE_CLASS_MAPPINGS = {}
> +      WEB_DIRECTORY = "js"
> +      EOF
> +            echo "console.log('fake')" > $out/js/fake.js

```suggestion
      mkdir -p $out/js
      cat > $out/__init__.py <<EOF
      NODE_CLASS_MAPPINGS = {}
      WEB_DIRECTORY = "js"
      EOF
      echo "console.log('fake')" > $out/js/fake.js
```
