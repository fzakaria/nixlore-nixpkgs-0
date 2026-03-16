From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy-sh: 2.18.0 -> 2.19.1
Date: Mon, 16 Mar 2026 16:02:37 +0000
Message-ID: <500437.c4068779381@nixpkgs.nixlore.dev>
In-Reply-To: <500437@nixpkgs.nixlore.dev>
References: <500437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500437#issuecomment-4068779381
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500437`
Commit: [`78d717d4b4979446f494a9703309bf9e2a8b2382`](https://github.com/NixOS/nixpkgs/commit/78d717d4b4979446f494a9703309bf9e2a8b2382) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/78d717d4b4979446f494a9703309bf9e2a8b2382..pull/500437/head))
Merge: [`81ac1206c6c6b02e388f84f1ae727b602047156d`](https://github.com/NixOS/nixpkgs/commit/81ac1206c6c6b02e388f84f1ae727b602047156d)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/23152601433

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ntfy-sh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ntfy-sh

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- ntfy-sh

---

Error logs: `x86_64-darwin`

ntfy-sh
<pre>unpacking source archive /nix/store/1piiip9np97f5r6zsdy09i31pz54lpkg-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
make: git: No such file or directory
make: git: No such file or directory
python3 -m venv ./venv
(. venv/bin/activate &amp;&amp; python3 -m mkdocs build)
INFO    -  Cleaning site directory
INFO    -  Building documentation to directory: /nix/build/nix-6641-1747687692/source/server/docs
INFO    -  Doc file &#x27;config.md&#x27; contains a link &#x27;#read-replicas&#x27;, but there is no such anchor on this page.
INFO    -  Documentation built in 4.24 seconds
Building subPackage .
# heckel.io/ntfy/v2/cmd
cmd/serve.go:524:26: undefined: maybeRunAsService
cmd/serve.go:532:5: undefined: sigHandlerConfigReload</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- ntfy-sh

---

Error logs: `aarch64-darwin`

ntfy-sh
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
make: git: No such file or directory
make: git: No such file or directory
python3 -m venv ./venv
(. venv/bin/activate &amp;&amp; python3 -m mkdocs build)
INFO    -  Cleaning site directory
INFO    -  Building documentation to directory: /nix/build/nix-5610-748490293/source/server/docs
INFO    -  Doc file &#x27;config.md&#x27; contains a link &#x27;#read-replicas&#x27;, but there is no such anchor on this page.
INFO    -  Documentation built in 1.78 seconds
Building subPackage .
# heckel.io/ntfy/v2/cmd
cmd/serve.go:524:26: undefined: maybeRunAsService
cmd/serve.go:532:5: undefined: sigHandlerConfigReload</pre>
