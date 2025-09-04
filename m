From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.firedrake: switch to fetchPypi
Date: Thu, 04 Sep 2025 01:30:30 +0000
Message-ID: <439367.c3251369140@nixpkgs.nixlore.dev>
In-Reply-To: <439367@nixpkgs.nixlore.dev>
References: <439367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439367#issuecomment-3251369140
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439367`
Commit: [`5ccf4ff94b5602b709410116c7fa3a90fa0f4b3a`](https://github.com/NixOS/nixpkgs/commit/5ccf4ff94b5602b709410116c7fa3a90fa0f4b3a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ccf4ff94b5602b709410116c7fa3a90fa0f4b3a..pull/439367/head))
Merge: [`9cf634d1da84a65b26d028c20e20de960da501b9`](https://github.com/NixOS/nixpkgs/commit/9cf634d1da84a65b26d028c20e20de960da501b9)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/17450176452

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.firedrake
- python312Packages.firedrake.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist

---

Error logs: `x86_64-linux`

python312Packages.firedrake
<pre>stripping (with command strip and flags -S -p) in  /nix/store/0qpxnq1i3mg6ii3fbpnhy73k7w9rs4v4-python3.12-firedrake-2025.4.2/lib /nix/store/0qpxnq1i3mg6ii3fbpnhy73k7w9rs4v4-python3.12-firedrake-2025.4.2/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/jxnbjrjmhs9x90xs35lijil8ifbmpwvf-python3.12-firedrake-2025.4.2-dist
checking for references to /build/ in /nix/store/jxnbjrjmhs9x90xs35lijil8ifbmpwvf-python3.12-firedrake-2025.4.2-dist...
patching script interpreter paths in /nix/store/jxnbjrjmhs9x90xs35lijil8ifbmpwvf-python3.12-firedrake-2025.4.2-dist
Rewriting #!/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/bin/python3.12 to #!/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11
wrapping `/nix/store/0qpxnq1i3mg6ii3fbpnhy73k7w9rs4v4-python3.12-firedrake-2025.4.2/bin/firedrake-clean&#x27;...
Rewriting #!/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/bin/python3.12 to #!/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11
wrapping `/nix/store/0qpxnq1i3mg6ii3fbpnhy73k7w9rs4v4-python3.12-firedrake-2025.4.2/bin/firedrake-preprocess-bibtex&#x27;...
Rewriting #!/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/bin/python3.12 to #!/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11
wrapping `/nix/store/0qpxnq1i3mg6ii3fbpnhy73k7w9rs4v4-python3.12-firedrake-2025.4.2/bin/pyop2-clean&#x27;...
Rewriting #!/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/bin/python3.12 to #!/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11
wrapping `/nix/store/0qpxnq1i3mg6ii3fbpnhy73k7w9rs4v4-python3.12-firedrake-2025.4.2/bin/firedrake-zenodo&#x27;...
Rewriting #!/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/bin/python3.12 to #!/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11
wrapping `/nix/store/0qpxnq1i3mg6ii3fbpnhy73k7w9rs4v4-python3.12-firedrake-2025.4.2/bin/spydump&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Found MPI implementation: openmpi
make: *** No rule to make target &#x27;check&#x27;.  Stop.</pre>

python313Packages.firedrake
<pre>stripping (with command strip and flags -S -p) in  /nix/store/s0r4xhfs0s08nkpd5fhgs2sqa4xh3p10-python3.13-firedrake-2025.4.2/lib /nix/store/s0r4xhfs0s08nkpd5fhgs2sqa4xh3p10-python3.13-firedrake-2025.4.2/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/vdiky6cvwm34kn4xpylrwzq3vjk33yqj-python3.13-firedrake-2025.4.2-dist
checking for references to /build/ in /nix/store/vdiky6cvwm34kn4xpylrwzq3vjk33yqj-python3.13-firedrake-2025.4.2-dist...
patching script interpreter paths in /nix/store/vdiky6cvwm34kn4xpylrwzq3vjk33yqj-python3.13-firedrake-2025.4.2-dist
Rewriting #!/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python3.13 to #!/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6
wrapping `/nix/store/s0r4xhfs0s08nkpd5fhgs2sqa4xh3p10-python3.13-firedrake-2025.4.2/bin/firedrake-clean&#x27;...
Rewriting #!/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python3.13 to #!/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6
wrapping `/nix/store/s0r4xhfs0s08nkpd5fhgs2sqa4xh3p10-python3.13-firedrake-2025.4.2/bin/firedrake-preprocess-bibtex&#x27;...
Rewriting #!/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python3.13 to #!/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6
wrapping `/nix/store/s0r4xhfs0s08nkpd5fhgs2sqa4xh3p10-python3.13-firedrake-2025.4.2/bin/pyop2-clean&#x27;...
Rewriting #!/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python3.13 to #!/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6
wrapping `/nix/store/s0r4xhfs0s08nkpd5fhgs2sqa4xh3p10-python3.13-firedrake-2025.4.2/bin/firedrake-zenodo&#x27;...
Rewriting #!/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python3.13 to #!/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6
wrapping `/nix/store/s0r4xhfs0s08nkpd5fhgs2sqa4xh3p10-python3.13-firedrake-2025.4.2/bin/spydump&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Found MPI implementation: openmpi
make: *** No rule to make target &#x27;check&#x27;.  Stop.</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.firedrake
- python312Packages.firedrake.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist

---

Error logs: `aarch64-linux`

python312Packages.firedrake
<pre>stripping (with command strip and flags -S -p) in  /nix/store/jk85f2h0knsk6934c7z7fkki3mkd5mfl-python3.12-firedrake-2025.4.2/lib /nix/store/jk85f2h0knsk6934c7z7fkki3mkd5mfl-python3.12-firedrake-2025.4.2/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/1mpnpsg0napl52g96gix3mc3z7vqgrsr-python3.12-firedrake-2025.4.2-dist
checking for references to /build/ in /nix/store/1mpnpsg0napl52g96gix3mc3z7vqgrsr-python3.12-firedrake-2025.4.2-dist...
patching script interpreter paths in /nix/store/1mpnpsg0napl52g96gix3mc3z7vqgrsr-python3.12-firedrake-2025.4.2-dist
Rewriting #!/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/bin/python3.12 to #!/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11
wrapping `/nix/store/jk85f2h0knsk6934c7z7fkki3mkd5mfl-python3.12-firedrake-2025.4.2/bin/firedrake-clean&#x27;...
Rewriting #!/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/bin/python3.12 to #!/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11
wrapping `/nix/store/jk85f2h0knsk6934c7z7fkki3mkd5mfl-python3.12-firedrake-2025.4.2/bin/firedrake-preprocess-bibtex&#x27;...
Rewriting #!/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/bin/python3.12 to #!/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11
wrapping `/nix/store/jk85f2h0knsk6934c7z7fkki3mkd5mfl-python3.12-firedrake-2025.4.2/bin/pyop2-clean&#x27;...
Rewriting #!/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/bin/python3.12 to #!/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11
wrapping `/nix/store/jk85f2h0knsk6934c7z7fkki3mkd5mfl-python3.12-firedrake-2025.4.2/bin/firedrake-zenodo&#x27;...
Rewriting #!/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/bin/python3.12 to #!/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11
wrapping `/nix/store/jk85f2h0knsk6934c7z7fkki3mkd5mfl-python3.12-firedrake-2025.4.2/bin/spydump&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Found MPI implementation: openmpi
make: *** No rule to make target &#x27;check&#x27;.  Stop.</pre>

python313Packages.firedrake
<pre>stripping (with command strip and flags -S -p) in  /nix/store/10wqg8vyzn5nzhxgsagf2r7kp0h31jp5-python3.13-firedrake-2025.4.2/lib /nix/store/10wqg8vyzn5nzhxgsagf2r7kp0h31jp5-python3.13-firedrake-2025.4.2/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/5f0x8372l29if0azfgj49v5mx83f24py-python3.13-firedrake-2025.4.2-dist
checking for references to /build/ in /nix/store/5f0x8372l29if0azfgj49v5mx83f24py-python3.13-firedrake-2025.4.2-dist...
patching script interpreter paths in /nix/store/5f0x8372l29if0azfgj49v5mx83f24py-python3.13-firedrake-2025.4.2-dist
Rewriting #!/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/bin/python3.13 to #!/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6
wrapping `/nix/store/10wqg8vyzn5nzhxgsagf2r7kp0h31jp5-python3.13-firedrake-2025.4.2/bin/firedrake-clean&#x27;...
Rewriting #!/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/bin/python3.13 to #!/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6
wrapping `/nix/store/10wqg8vyzn5nzhxgsagf2r7kp0h31jp5-python3.13-firedrake-2025.4.2/bin/firedrake-preprocess-bibtex&#x27;...
Rewriting #!/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/bin/python3.13 to #!/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6
wrapping `/nix/store/10wqg8vyzn5nzhxgsagf2r7kp0h31jp5-python3.13-firedrake-2025.4.2/bin/pyop2-clean&#x27;...
Rewriting #!/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/bin/python3.13 to #!/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6
wrapping `/nix/store/10wqg8vyzn5nzhxgsagf2r7kp0h31jp5-python3.13-firedrake-2025.4.2/bin/firedrake-zenodo&#x27;...
Rewriting #!/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/bin/python3.13 to #!/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6
wrapping `/nix/store/10wqg8vyzn5nzhxgsagf2r7kp0h31jp5-python3.13-firedrake-2025.4.2/bin/spydump&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Found MPI implementation: openmpi
make: *** No rule to make target &#x27;check&#x27;.  Stop.</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.firedrake
- python312Packages.firedrake.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist

---

Error logs: `aarch64-darwin`

python312Packages.firedrake
<pre>/nix/store/ys3jlkmgifdcfyrw44l6lngmnl4569qp-python3.12-firedrake-2025.4.2/lib/python3.12/site-packages/pyop2/scripts/spydump: interpreter directive changed from &quot;#!/usr/bin/env python&quot; to &quot;/nix/store/msrmjs47wva2hk6bvqzh4b40rd5n0sqx-python3-3.12.11/bin/python&quot;
stripping (with command strip and flags -S) in  /nix/store/ys3jlkmgifdcfyrw44l6lngmnl4569qp-python3.12-firedrake-2025.4.2/lib /nix/store/ys3jlkmgifdcfyrw44l6lngmnl4569qp-python3.12-firedrake-2025.4.2/bin
checking for references to /nix/build/nix-build-python3.12-firedrake-2025.4.2.drv-6987-3019159366/ in /nix/store/ls8rgkz498b4vgv4k3rpghr9yn1qx70k-python3.12-firedrake-2025.4.2-dist...
patching script interpreter paths in /nix/store/ls8rgkz498b4vgv4k3rpghr9yn1qx70k-python3.12-firedrake-2025.4.2-dist
Rewriting #!/nix/store/msrmjs47wva2hk6bvqzh4b40rd5n0sqx-python3-3.12.11/bin/python3.12 to #!/nix/store/msrmjs47wva2hk6bvqzh4b40rd5n0sqx-python3-3.12.11
wrapping `/nix/store/ys3jlkmgifdcfyrw44l6lngmnl4569qp-python3.12-firedrake-2025.4.2/bin/spydump&#x27;...
Rewriting #!/nix/store/msrmjs47wva2hk6bvqzh4b40rd5n0sqx-python3-3.12.11/bin/python3.12 to #!/nix/store/msrmjs47wva2hk6bvqzh4b40rd5n0sqx-python3-3.12.11
wrapping `/nix/store/ys3jlkmgifdcfyrw44l6lngmnl4569qp-python3.12-firedrake-2025.4.2/bin/pyop2-clean&#x27;...
Rewriting #!/nix/store/msrmjs47wva2hk6bvqzh4b40rd5n0sqx-python3-3.12.11/bin/python3.12 to #!/nix/store/msrmjs47wva2hk6bvqzh4b40rd5n0sqx-python3-3.12.11
wrapping `/nix/store/ys3jlkmgifdcfyrw44l6lngmnl4569qp-python3.12-firedrake-2025.4.2/bin/firedrake-clean&#x27;...
Rewriting #!/nix/store/msrmjs47wva2hk6bvqzh4b40rd5n0sqx-python3-3.12.11/bin/python3.12 to #!/nix/store/msrmjs47wva2hk6bvqzh4b40rd5n0sqx-python3-3.12.11
wrapping `/nix/store/ys3jlkmgifdcfyrw44l6lngmnl4569qp-python3.12-firedrake-2025.4.2/bin/firedrake-zenodo&#x27;...
Rewriting #!/nix/store/msrmjs47wva2hk6bvqzh4b40rd5n0sqx-python3-3.12.11/bin/python3.12 to #!/nix/store/msrmjs47wva2hk6bvqzh4b40rd5n0sqx-python3-3.12.11
wrapping `/nix/store/ys3jlkmgifdcfyrw44l6lngmnl4569qp-python3.12-firedrake-2025.4.2/bin/firedrake-preprocess-bibtex&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Found MPI implementation: openmpi
make: *** No rule to make target &#x27;check&#x27;.  Stop.</pre>
