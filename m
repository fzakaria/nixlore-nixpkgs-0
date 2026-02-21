From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Sat, 21 Feb 2026 17:09:07 +0000
Message-ID: <491124.c3939104292@nixpkgs.nixlore.dev>
In-Reply-To: <491124@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#issuecomment-3939104292
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- voxtype-vulkan

  :white_check_mark: 2 packages built:

- voxtype
- voxtype-onnx

## error building voxtype-vulkan -
```
CMake Error at /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
  Could NOT find Vulkan (missing: glslc) (found version "1.4.335")
```
glslc is the `shaderc` package
