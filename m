From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppitertools: 2.1 -> 2.3
Date: Mon, 18 May 2026 00:59:21 +0000
Message-ID: <521316.c4473269170@nixpkgs.nixlore.dev>
In-Reply-To: <521316@nixpkgs.nixlore.dev>
References: <521316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521316#issuecomment-4473269170
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521316`
Commit: [`dd8b0df563e2670d0fde89b86c2abf32b2bcc4c6`](https://github.com/NixOS/nixpkgs/commit/dd8b0df563e2670d0fde89b86c2abf32b2bcc4c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd8b0df563e2670d0fde89b86c2abf32b2bcc4c6..pull/521316/head))
Merge: [`4778c72d4fbec28502c8182b61ad553ef02df4dc`](https://github.com/NixOS/nixpkgs/commit/4778c72d4fbec28502c8182b61ad553ef02df4dc)

Logs: https://github.com/theobori/nixpkgs-review-gha/actions/runs/26007862545

---
### `x86_64-linux`

  :x: 1 package failed to build:

- cppitertools

---

Error logs: `x86_64-linux`

cppitertools
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/9shsyyrrg8xdwbic3yxjkyc6zyrp6vrl-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation cppitertools-2.3: ERROR: pattern \ \ DIRECTORY\ . doesn&#x27;t match anything in file &#x27;CMakeLists.txt&#x27;</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- cppitertools

---

Error logs: `aarch64-linux`

cppitertools
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/9shsyyrrg8xdwbic3yxjkyc6zyrp6vrl-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation cppitertools-2.3: ERROR: pattern \ \ DIRECTORY\ . doesn&#x27;t match anything in file &#x27;CMakeLists.txt&#x27;</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- cppitertools

---

Error logs: `x86_64-darwin`

cppitertools
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/9shsyyrrg8xdwbic3yxjkyc6zyrp6vrl-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation cppitertools-2.3: ERROR: pattern \ \ DIRECTORY\ . doesn&#x27;t match anything in file &#x27;CMakeLists.txt&#x27;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- cppitertools

---

Error logs: `aarch64-darwin`

cppitertools
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/9shsyyrrg8xdwbic3yxjkyc6zyrp6vrl-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation cppitertools-2.3: ERROR: pattern \ \ DIRECTORY\ . doesn&#x27;t match anything in file &#x27;CMakeLists.txt&#x27;</pre>
