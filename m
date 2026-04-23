From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave-origin: init at 1.91.157
Date: Thu, 23 Apr 2026 19:35:16 +0000
Message-ID: <511131.c4307310720@nixpkgs.nixlore.dev>
In-Reply-To: <511131@nixpkgs.nixlore.dev>
References: <511131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511131#issuecomment-4307310720
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511131`
Commit: [`4b6816af3244809e21414516e2cfd4f6d22531d4`](https://github.com/NixOS/nixpkgs/commit/4b6816af3244809e21414516e2cfd4f6d22531d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b6816af3244809e21414516e2cfd4f6d22531d4..pull/511131/head))
Merge: [`96add7e6cd389a502950f0dd8e3121024ff6b49e`](https://github.com/NixOS/nixpkgs/commit/96add7e6cd389a502950f0dd8e3121024ff6b49e)

Logs: https://github.com/Bad3r/nixpkgs-review-gha/actions/runs/24854698844

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- brave-origin

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- brave-origin

---

Error logs: `x86_64-darwin`

brave-origin
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/6bjs75m0925j2k9qj2p8cv4ig0ljr3qf-brave-origin-v1.91.71-darwin-x64.zip
source root is Brave Origin Nightly.app
setting SOURCE_DATE_EPOCH to timestamp 1776468215 of file &quot;Brave
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
cp: cannot stat &#x27;Brave Origin Nightly.app&#x27;: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- brave-origin

---

Error logs: `aarch64-darwin`

brave-origin
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/77xl5wmccqjr2m8ki2glp9x4lrp24c93-brave-origin-v1.91.71-darwin-arm64.zip
source root is Brave Origin Nightly.app
setting SOURCE_DATE_EPOCH to timestamp 1776461087 of file &quot;Brave
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
cp: cannot stat &#x27;Brave Origin Nightly.app&#x27;: No such file or directory</pre>
