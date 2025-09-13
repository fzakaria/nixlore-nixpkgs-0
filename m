From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anyrun: version 25.9.0 - no search results, plugins don't load
Date: Sat, 13 Sep 2025 14:20:12 +0000
Message-ID: <442137.c3288447655@nixpkgs.nixlore.dev>
In-Reply-To: <442137@nixpkgs.nixlore.dev>
References: <442137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442137#issuecomment-3288447655
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, still doesn't work 🤷 

```
$ nix run github:anyrun-org/anyrun/e71636fec37f9bce11520440b60ed6e96435bc56
[anyrun] Failed to locate library for plugin libapplications.so, not loading
[anyrun] Failed to locate library for plugin libsymbols.so, not loading
[anyrun] Failed to locate library for plugin libshell.so, not loading
[anyrun] Failed to locate library for plugin libtranslate.so, not loading
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:949: FINISHME: support YUV colorspace with DRM format modifiers
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:981: FINISHME: support more multi-planar formats with DRM modifiers
```

And `ANYRUN_PLUGINS` is set upstream:

https://github.com/anyrun-org/anyrun/blob/e71636fec37f9bce11520440b60ed6e96435bc56/nix/packages/anyrun.nix#L75
