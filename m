From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argtable: 3.2.2 -> 3.3.1
Date: Wed, 08 Oct 2025 22:43:37 +0000
Message-ID: <450094.c3383468186@nixpkgs.nixlore.dev>
In-Reply-To: <450094@nixpkgs.nixlore.dev>
References: <450094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450094#issuecomment-3383468186
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450094`
Commit: [`0128d0c84321bd132c570643a65e2809eeb74d69`](https://github.com/NixOS/nixpkgs/commit/0128d0c84321bd132c570643a65e2809eeb74d69) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0128d0c84321bd132c570643a65e2809eeb74d69..pull/450094/head))
Merge: [`49dcfbf37491c53e3b9c2ec24b5d8e6e59b3234a`](https://github.com/NixOS/nixpkgs/commit/49dcfbf37491c53e3b9c2ec24b5d8e6e59b3234a)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/18359726072

---
### `x86_64-linux`

  :x: 1 package failed to build:

- libjson-rpc-cpp

  :white_check_mark: 6 packages built:

- argtable
- astroterm
- blisp
- clustal-omega
- openomf
- pineflash

---

Error logs: `x86_64-linux`

libjson-rpc-cpp
<pre>unpacking source archive /nix/store/sj9c9p73wq0v356hs7b6hng5642341l9-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
/build/source/Build /build/source
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- libjson-rpc-cpp

  :white_check_mark: 6 packages built:

- argtable
- astroterm
- blisp
- clustal-omega
- openomf
- pineflash

---

Error logs: `aarch64-linux`

libjson-rpc-cpp
<pre>unpacking source archive /nix/store/sj9c9p73wq0v356hs7b6hng5642341l9-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
/build/source/Build /build/source
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- argtable
- astroterm
- blisp
- clustal-omega
- openomf

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- argtable
- astroterm
- blisp
- clustal-omega
- openomf
