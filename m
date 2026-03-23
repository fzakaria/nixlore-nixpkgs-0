From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmd-server: 1.13.0 -> 1.14.1
Date: Mon, 23 Mar 2026 14:12:40 +0000
Message-ID: <502650.c4110929132@nixpkgs.nixlore.dev>
In-Reply-To: <502650@nixpkgs.nixlore.dev>
References: <502650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502650#issuecomment-4110929132
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502650`
Commit: [`3db6168a1fae6713caa635d1071641191c7487b7`](https://github.com/NixOS/nixpkgs/commit/3db6168a1fae6713caa635d1071641191c7487b7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3db6168a1fae6713caa635d1071641191c7487b7..pull/502650/head))
Merge: [`9da893871300342a0eb5fc14be5689506bbab1f3`](https://github.com/NixOS/nixpkgs/commit/9da893871300342a0eb5fc14be5689506bbab1f3)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/23441305432

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fmd-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fmd-server

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- fmd-server

---

Error logs: `x86_64-darwin`

fmd-server
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/9gidzzx9ppmr4d4lqhhcn2i9yzbw0y00-source
source root is source
cp: cannot create directory &#x27;/build/source/web/&#x27;: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- fmd-server

---

Error logs: `aarch64-darwin`

fmd-server
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/9gidzzx9ppmr4d4lqhhcn2i9yzbw0y00-source
source root is source
cp: cannot create directory &#x27;/build/source/web/&#x27;: No such file or directory</pre>
