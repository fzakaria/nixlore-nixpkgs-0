From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boulder: 0.20251118.0 -> 0.20260331.0; modernize; adopt
Date: Sun, 05 Apr 2026 13:41:01 +0000
Message-ID: <506950.c4188909118@nixpkgs.nixlore.dev>
In-Reply-To: <506950@nixpkgs.nixlore.dev>
References: <506950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506950#issuecomment-4188909118
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506950`
Commit: [`ff16017f088afd033bb65de8c5afb5aa6c7d2146`](https://github.com/NixOS/nixpkgs/commit/ff16017f088afd033bb65de8c5afb5aa6c7d2146) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff16017f088afd033bb65de8c5afb5aa6c7d2146..pull/506950/head))
Merge: [`b09170d69fbd07626eea3edaba9e54faf150441e`](https://github.com/NixOS/nixpkgs/commit/b09170d69fbd07626eea3edaba9e54faf150441e)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/24002604040

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- boulder

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- boulder

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- boulder

---

Error logs: `x86_64-darwin`

boulder
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/ik2igmbg64y30wf4vkwmf12lbs24zhyz-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd/boulder
buildPhase completed in 1 minutes 49 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Generating ipki/...
ok  	github.com/letsencrypt/boulder/allowlist	0.353s
listen tcp 127.0.0.1:4053: bind: operation not permitted
Timeout reached while testing for the dns server to come up
FAIL	github.com/letsencrypt/boulder/bdns	5.917s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- boulder

---

Error logs: `aarch64-darwin`

boulder
<pre>unpacking source archive /nix/store/ik2igmbg64y30wf4vkwmf12lbs24zhyz-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd/boulder
buildPhase completed in 54 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Generating ipki/...
ok  	github.com/letsencrypt/boulder/allowlist	0.012s
listen tcp 127.0.0.1:4053: bind: operation not permitted
Timeout reached while testing for the dns server to come up
FAIL	github.com/letsencrypt/boulder/bdns	5.024s
FAIL</pre>
