From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tts-mod-vault: init at 1.3.0
Date: Fri, 03 Oct 2025 00:21:09 +0000
Message-ID: <447885.c3363697568@nixpkgs.nixlore.dev>
In-Reply-To: <447885@nixpkgs.nixlore.dev>
References: <447885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447885#issuecomment-3363697568
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 447885`
Commit: [`242d3163b78829e1adb263154ab9223e9c01d97b`](https://github.com/NixOS/nixpkgs/commit/242d3163b78829e1adb263154ab9223e9c01d97b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/242d3163b78829e1adb263154ab9223e9c01d97b..pull/447885/head))
Merge: [`ededab20fe3b8d34ce59bc46bd6a3efd973b8555`](https://github.com/NixOS/nixpkgs/commit/ededab20fe3b8d34ce59bc46bd6a3efd973b8555)

Logs: https://github.com/ToasterUwU/nixpkgs-review-gha/actions/runs/18208702827

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- tts-mod-vault
- tts-mod-vault.debug
- tts-mod-vault.pubcache

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- tts-mod-vault
- tts-mod-vault.debug
- tts-mod-vault.pubcache

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- tts-mod-vault
- tts-mod-vault.debug
- tts-mod-vault.pubcache

---

Error logs: `x86_64-darwin`

tts-mod-vault
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/99fgsf90wy4jkgwwzhfgf3349m7d020f-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Executing dartConfigHook
Setting up SDK</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- tts-mod-vault
- tts-mod-vault.debug
- tts-mod-vault.pubcache

---

Error logs: `aarch64-darwin`

tts-mod-vault
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/99fgsf90wy4jkgwwzhfgf3349m7d020f-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Executing dartConfigHook
Setting up SDK</pre>
