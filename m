From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pretendard: use installFonts
Date: Mon, 03 Aug 2026 22:18:11 +0000
Message-ID: <525009.c5172344873@nixpkgs.nixlore.dev>
In-Reply-To: <525009@nixpkgs.nixlore.dev>
References: <525009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525009#issuecomment-5172344873
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525009`
Commit: `71d0da49157ddb2316cc2a4f617dd9e49b75faf9`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pretendard-std

  :white_check_mark: 3 packages built:

- pretendard
- pretendard-gov
- pretendard-jp

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pretendard-std

  :white_check_mark: 3 packages built:

- pretendard
- pretendard-gov
- pretendard-jp

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- pretendard-std

  :white_check_mark: 3 packages built:

- pretendard
- pretendard-gov
- pretendard-jp

---

pretendard-std
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/9cnxb8i604ikxa7j0xw3yj3785kilzqn-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install: will not overwrite just-created &#x27;/nix/store/gknqm91pmi8ic21mb1nymvpadgdmfby4-pretendard-std-1.3.9/share/fonts/truetype/PretendardStdVariable.ttf&#x27; with &#x27;./public/variable/PretendardStdVariable.ttf&#x27;</pre>

---

pretendard-std
<pre>copying path &#x27;/nix/store/k8rasdqkj55c05lcqda1v1v8qdq058w1-install-fonts-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/9cnxb8i604ikxa7j0xw3yj3785kilzqn-source&#x27; from &#x27;https://cache.nixos.org&#x27;...
Running phase: unpackPhase
unpacking source archive /nix/store/9cnxb8i604ikxa7j0xw3yj3785kilzqn-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
install: will not overwrite just-created &#x27;/nix/store/5m0r47ik3d7xzixz4q0382qy4xr9nsh5-pretendard-std-1.3.9/share/fonts/truetype/PretendardStdVariable.ttf&#x27; with &#x27;./public/variable/PretendardStdVariable.ttf&#x27;</pre>

---

pretendard-std
<pre>copying path &#x27;/nix/store/p1amwa98q9i6jh22z50l46b70kdc6v5z-install-fonts-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/9cnxb8i604ikxa7j0xw3yj3785kilzqn-source&#x27; from &#x27;https://cache.nixos.org&#x27;...
Running phase: unpackPhase
unpacking source archive /nix/store/9cnxb8i604ikxa7j0xw3yj3785kilzqn-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
install: will not overwrite just-created &#x27;/nix/store/s1gzznpcn597plqs65sl1pl4jxw8ayz8-pretendard-std-1.3.9/share/fonts/truetype/PretendardStdVariable.ttf&#x27; with &#x27;./public/static/alternative/PretendardStdVariable.ttf&#x27;</pre>
