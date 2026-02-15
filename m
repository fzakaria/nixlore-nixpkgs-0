From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] [Backport release-25.11] opencode,opencode-desktop: 1.1.14 -> 1.2.1
Date: Sun, 15 Feb 2026 14:59:50 +0000
Message-ID: <490360.c3904625352@nixpkgs.nixlore.dev>
In-Reply-To: <490360@nixpkgs.nixlore.dev>
References: <490360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490360#issuecomment-3904625352
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490360`
Commit: [`acae5a1956747dadca379154bf2e6a5b275c9698`](https://github.com/NixOS/nixpkgs/commit/acae5a1956747dadca379154bf2e6a5b275c9698) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/acae5a1956747dadca379154bf2e6a5b275c9698..pull/490360/head))
Merge: [`e87432fe17177838cb733c78340ea46b6df1b305`](https://github.com/NixOS/nixpkgs/commit/e87432fe17177838cb733c78340ea46b6df1b305)

Logs: https://github.com/delafthi/nixpkgs-review-gha/actions/runs/22037299450

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- opencode
- opencode-desktop

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- opencode
- opencode-desktop

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- opencode
- opencode-desktop

---

Error logs: `x86_64-darwin`

opencode
<pre>    &quot;thdxr&quot;,
    &quot;kommander&quot;,
    &quot;jayair&quot;,
    &quot;fwang&quot;,
    &quot;adamdotdevin&quot;,
    &quot;iamdavidhill&quot;,
    &quot;opencode-agent[bot]&quot;,
    &quot;R44VC0RP&quot;
  ]
}
Generated models-snapshot.ts
Loaded 3 migrations
building opencode-darwin-x64
warn: CPU lacks AVX support, strange crashes may occur. Reinstall Bun or use *-baseline build:
  https://github.com/oven-sh/bun/releases/download/bun-v1.3.3/bun-darwin-x64-baseline.zip
schema.json
ERROR 2026-02-15T14:31:06 +398ms service=models.dev error=Unable to connect. Is the computer able to access the url? Failed to fetch models.dev
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/bs9zsmj9ghnybwkkznrvvkxjzzd6q0f6-opencode-1.2.1/share/bash-completion/completions/opencode.bash&#x27; does not exist or has zero size</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- opencode
- opencode-desktop

---

Error logs: `aarch64-darwin`

opencode
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/bhg0fhnjcq2v49a7xgfpj0hz32j2rj5j-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }</pre>
