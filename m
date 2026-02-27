From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luaposix: 34.1.1-1 -> 36.3-1
Date: Fri, 27 Feb 2026 13:52:26 +0000
Message-ID: <494581.c3973073912@nixpkgs.nixlore.dev>
In-Reply-To: <494581@nixpkgs.nixlore.dev>
References: <494581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494581#issuecomment-3973073912
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494581`
Commit: `41d1315cff3f3a87170753f7bb0b07d90e02dc54`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- lua51Packages.luaposix
- lua51Packages.readline
- luajitPackages.luaposix
- luajitPackages.readline

  :white_check_mark: 6 packages built:

- luaPackages.luaposix (lua52Packages.luaposix)
- luaPackages.readline (lua52Packages.readline)
- lua53Packages.luaposix
- lua53Packages.readline
- lua54Packages.luaposix
- lua54Packages.readline

---

Error logs: `x86_64-linux`

lua51Packages.luaposix
<pre>source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }

Missing dependencies for luaposix 36.3-1:
   bit32 (not installed)

luaposix 36.3-1 depends on lua &gt;= 5.1, &lt; 5.5 (5.1-1 provided by VM: success)
luaposix 36.3-1 depends on bit32 (not installed)
Warning: Failed searching manifest: Failed downloading https://luarocks.org/manifest-5.1 - no downloader tool available, please install wget or curl in your system

Error: Could not satisfy dependency bit32: No results matching query were found for Lua 5.1.</pre>
