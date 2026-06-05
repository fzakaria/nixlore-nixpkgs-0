From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-05-04 -> 0-unstable-2026-06-05, chromium-hsts-preload-list: init at 151.0.7891.2
Date: Fri, 05 Jun 2026 07:22:39 +0000
Message-ID: <528042.c4629159143@nixpkgs.nixlore.dev>
In-Reply-To: <528042@nixpkgs.nixlore.dev>
References: <528042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528042#issuecomment-4629159143
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528042`
Commit: [`c2441e5b36e694ff5906a4add7f503ad486c8f7b`](https://github.com/NixOS/nixpkgs/commit/c2441e5b36e694ff5906a4add7f503ad486c8f7b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2441e5b36e694ff5906a4add7f503ad486c8f7b..pull/528042/head))
Merge: [`47a925b161bd0768050918371b170882e7e5c9e8`](https://github.com/NixOS/nixpkgs/commit/47a925b161bd0768050918371b170882e7e5c9e8)

Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/27001205608

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ladybird

---

ladybird
<pre>-- Found WrapAtomic: TRUE
-- Found OpenGL: /nix/store/dpi7sgi4dmnddwjwdi57d8x06sx49vkn-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/yp9izjlvclh8v9zidcnfcnms0kh9j60x-vulkan-headers-1.4.341.0/include
-- Configuring done (22.0s)
-- Generating done (0.6s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4
[0/2] Re-checking globbed directories...
ninja: error: &#x27;Caches/HSTSPreload&#x27;, needed by &#x27;Libraries/LibHTTP/HSTSPreloadData.cpp&#x27;, missing and no known rule to make it</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ladybird

---

ladybird
<pre>-- Found WrapAtomic: TRUE
-- Found OpenGL: /nix/store/p5iv52zcvrv7qh96jj8hhv5f28knzvy2-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/s4fb6c7zswvsp82kfvvb2ysx9ngqpkhg-vulkan-headers-1.4.341.0/include
-- Configuring done (19.6s)
-- Generating done (0.5s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4
[0/2] Re-checking globbed directories...
ninja: error: &#x27;Caches/HSTSPreload&#x27;, needed by &#x27;Libraries/LibHTTP/HSTSPreloadData.cpp&#x27;, missing and no known rule to make it</pre>
