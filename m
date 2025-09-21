From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] {python3packages.py,}meshlab: 2023.12 -> 2025.07 + use system dependencies , and update dependencies
Date: Sun, 21 Sep 2025 22:26:54 +0000
Message-ID: <445078.c3316305128@nixpkgs.nixlore.dev>
In-Reply-To: <445078@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078#issuecomment-3316305128
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445078`
Commit: `e6a43460d3e6a1113b56d04bb7619c0b16475717`

---
### `x86_64-linux`

  :white_check_mark: 21 packages built:

- corto
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- levmar
- lib3mf
- lib3mf.dev
- libigl
- meshlab
- openbrf
- openmvs
- openscad
- openscad-unstable
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- snis-unwrapped
- tinygltf
- vcg
- vclab-nexus
- vclab-nexus.bin
- wings

### `aarch64-darwin`

  :x: 1 package failed to build:

- openscad

  :white_check_mark: 13 packages built:

- corto
- levmar
- lib3mf
- lib3mf.dev
- libigl
- meshlab
- openmvs
- openscad-unstable
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- tinygltf
- vcg
- vclab-nexus
- vclab-nexus.bin

Openscad fail on darwin seems unrelated:
```
[nix-shell:~/.cache/nixpkgs-review/pr-445078-1]$ grep error logs/openscad-aarch64-darwin.log 
otool: error: '/opt/local/lib/libboost_thread*': No such file or directory
src/node.cc:107:67: error: no member named 'mem_fun' in namespace 'std'; did you mean 'mem_fn'?
1 error generated.
```
