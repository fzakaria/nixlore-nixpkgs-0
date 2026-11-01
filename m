From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renderdoc: 1.46 -> 1.47
Date: Sun, 01 Nov 2026 23:22:06 +0000
Message-ID: <581517.c6565429356@nixpkgs.nixlore.dev>
In-Reply-To: <581517@nixpkgs.nixlore.dev>
References: <581517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581517#issuecomment-6565429356
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running my custom rust based vulkan game engine with `VK_LOADER_DEBUG=all` yields *alot* but weirdly i am seeing

```
[Vulkan Loader] WARNING:        Removing layer VK_LAYER_RENDERDOC_Capture (/run/current-system/sw/share/vulkan/implicit_layer.d/renderdoc_capture.json) because it is a duplicate of VK_LAYER_RENDERDOC_Capture (/home/assassin/.local/share/vulkan/implicit_layer.d/renderdoc_capture.json)
[Vulkan Loader] ERROR:          /nix/store/0d8g8n0a11v6f5m2h416ajyxmnkwc3md-glibc-2.42-67/lib/libm.so.6: version `GLIBC_2.43' not found (required by /nix/store/q4jnwis5pg6g8z0ph4pq9a3sibix7xa6-renderdoc-1.47/lib/librenderdoc.so)
```
