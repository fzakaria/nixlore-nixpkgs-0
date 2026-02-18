From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stoat-desktop: build from source, darwin support, 1.1.12 -> 1.2.0
Date: Wed, 18 Feb 2026 01:02:23 +0000
Message-ID: <489913.c3917887881@nixpkgs.nixlore.dev>
In-Reply-To: <489913@nixpkgs.nixlore.dev>
References: <489913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489913#issuecomment-3917887881
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489913`
Commit: [`9ed6c79e310c10169902973cd61c82edda67f3cb`](https://github.com/NixOS/nixpkgs/commit/9ed6c79e310c10169902973cd61c82edda67f3cb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ed6c79e310c10169902973cd61c82edda67f3cb..pull/489913/head))
Merge: [`5499d361a94ea36f4b198a0b197707f878af4a96`](https://github.com/NixOS/nixpkgs/commit/5499d361a94ea36f4b198a0b197707f878af4a96)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/22121915803

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stoat-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stoat-desktop

---
### `x86_64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- stoat-desktop

---

Error logs: `x86_64-darwin`

stoat-desktop
<pre>    t
    /
    m
    a
    k
    e
    
    [
    3
    9m
buildPhase completed in 1 minutes 22 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
no Makefile or custom checkPhase, doing nothing
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
cp: missing destination file operand after &#x27;out/Stoat-darwin-x64/Stoat.app&#x27;
Try &#x27;cp --help&#x27; for more information.</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- stoat-desktop

---

Error logs: `aarch64-darwin`

stoat-desktop
<pre>  a
  t
  i
  o
  n
[2
  m[2
  2m[2
  m[2
  2m a
  k
  e
  t
  a
  r
  g
  e
  t
  s
 ELIFECYCLE  Command failed with exit code 1.</pre>
