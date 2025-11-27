From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boulder: 2025-04-17 -> v0.20251118.0, fix build
Date: Thu, 27 Nov 2025 20:31:03 +0000
Message-ID: <465679.c3587208628@nixpkgs.nixlore.dev>
In-Reply-To: <465679@nixpkgs.nixlore.dev>
References: <465679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465679#issuecomment-3587208628
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465679`
Commit: [`86704062783019b09656a306280281e16ece21e5`](https://github.com/NixOS/nixpkgs/commit/86704062783019b09656a306280281e16ece21e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/86704062783019b09656a306280281e16ece21e5..pull/465679/head))
Merge: [`119dac04082c07b09de2e444f5a674b14e1cf95d`](https://github.com/NixOS/nixpkgs/commit/119dac04082c07b09de2e444f5a674b14e1cf95d)

Logs: https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/19747109939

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
unpacking source archive /nix/store/yycpgg1i51bxb93k8d46cxj2fkmkymqg-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd/boulder
buildPhase completed in 1 minutes 50 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Generating ipki/...
ok  	github.com/letsencrypt/boulder/allowlist	0.390s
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
<pre>unpacking source archive /nix/store/yycpgg1i51bxb93k8d46cxj2fkmkymqg-source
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
buildPhase completed in 30 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Generating ipki/...
ok  	github.com/letsencrypt/boulder/allowlist	0.012s
listen tcp 127.0.0.1:4053: bind: operation not permitted
Timeout reached while testing for the dns server to come up
FAIL	github.com/letsencrypt/boulder/bdns	5.020s
FAIL</pre>
