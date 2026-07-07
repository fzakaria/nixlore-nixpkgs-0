From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Tue, 07 Jul 2026 21:50:19 +0000
Message-ID: <515744.c4909367063@nixpkgs.nixlore.dev>
In-Reply-To: <515744@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#issuecomment-4909367063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I get the following problems:
- `[INFO] comfy-aimdo failed to load: /nix/store/h7hxxj6pqj9cygdb8jh6wci8c12ihrs5-python3.13-comfy-aimdo-0.4.10/lib/python3.13/site-packages/comfy_aimdo/aimdo.so: cannot open shared object file: No such file or directory` and that file does not exist `/nix/store/h7hxxj6pqj9cygdb8jh6wci8c12ihrs5-python3.13-comfy-aimdo-0.4.10/lib/python3.13/site-packages/comfy_aimdo/aimdo.so`
- `[WARNING] WARNING: You need pytorch with cu130 or higher to use optimized CUDA operations.` not sure if my card is too old
- `[INFO] Found comfy_kitchen backend cuda: {'available': False, 'disabled': True, 'unavailable_reason': 'Extension file not found: /nix/store/6ixd40v3nvnq2yxa2mjsgy72r97vkgav-python3-3.13.13-env/lib/python3.13/site-packages/comfy_kitchen/backends/cuda/_C.abi3.so', 'capabilities': []}` `/nix/store/6ixd40v3nvnq2yxa2mjsgy72r97vkgav-python3-3.13.13-env/lib/python3.13/site-packages/comfy_kitchen/backends/cuda/_C.abi3.so` that also does not exist.
