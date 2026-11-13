From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.perplexityai: 0.42.0 -> 0.46.1
Date: Fri, 13 Nov 2026 01:23:38 +0000
Message-ID: <587457.c6840983396@nixpkgs.nixlore.dev>
In-Reply-To: <587457@nixpkgs.nixlore.dev>
References: <587457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587457#issuecomment-6840983396
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587457 --checkout commit`
Commit: `13ba0eeffaf0f76f411f01ac56a2fce787c7d9e6`

---
### `aarch64-darwin`

  ❌ 4 packages failed to build:

- python314Packages.perplexityai
- python313Packages.perplexityai
- python313Packages.langchain-perplexity
- python314Packages.langchain-perplexity

---

python314Packages.perplexityai
<pre>Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/w8alcflfkm66s9gchgslfzahspbvfwdp-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/uv.toml&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation python3.14-perplexityai-0.46.1: ERROR: pattern \&quot;hatchling==1.26.3\&quot; doesn&#x27;t match anything in file &#x27;pyproject.toml&#x27;</pre>

python313Packages.perplexityai
<pre>Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/w8alcflfkm66s9gchgslfzahspbvfwdp-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/uv.toml&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation python3.13-perplexityai-0.46.1: ERROR: pattern \&quot;hatchling==1.26.3\&quot; doesn&#x27;t match anything in file &#x27;pyproject.toml&#x27;</pre>
