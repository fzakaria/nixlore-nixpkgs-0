From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typodermic-free-fonts: 2024-04 -> 2024-12
Date: Fri, 19 Dec 2025 00:10:56 +0000
Message-ID: <472220.c3672820889@nixpkgs.nixlore.dev>
In-Reply-To: <472220@nixpkgs.nixlore.dev>
References: <472220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472220#issuecomment-3672820889
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472220`
Commit: [`fc1bc66bd722014d5a94d9c87309d257e18af816`](https://github.com/NixOS/nixpkgs/commit/fc1bc66bd722014d5a94d9c87309d257e18af816) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fc1bc66bd722014d5a94d9c87309d257e18af816..pull/472220/head))
Merge: [`99858ad40be8bc89a4a9dac740adf3ea8822f72d`](https://github.com/NixOS/nixpkgs/commit/99858ad40be8bc89a4a9dac740adf3ea8822f72d)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20355203246

---
### `x86_64-linux`

  :x: 1 package failed to build:

- typodermic-free-fonts

---

Error logs: `x86_64-linux`

typodermic-free-fonts
<pre>Running phase: patchPhase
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
cp: cannot stat &#x27;/nix/store/v68pl7gskjv4vvay81qsr462m80x07pm-source/Typodermic Fonts&#x27;: No such file or directory</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- typodermic-free-fonts

---

Error logs: `aarch64-linux`

typodermic-free-fonts
<pre>Running phase: patchPhase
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
cp: cannot stat &#x27;/nix/store/v68pl7gskjv4vvay81qsr462m80x07pm-source/Typodermic Fonts&#x27;: No such file or directory</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- typodermic-free-fonts

---

Error logs: `x86_64-darwin`

typodermic-free-fonts
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
cp: cannot stat &#x27;/nix/store/v68pl7gskjv4vvay81qsr462m80x07pm-source/Typodermic Fonts&#x27;: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- typodermic-free-fonts

---

Error logs: `aarch64-darwin`

typodermic-free-fonts
<pre>Running phase: patchPhase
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
cp: cannot stat &#x27;/nix/store/v68pl7gskjv4vvay81qsr462m80x07pm-source/Typodermic Fonts&#x27;: No such file or directory</pre>
