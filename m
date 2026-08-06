From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.tensorrt: 10.14.1 -> 10.16.1
Date: Thu, 06 Aug 2026 07:18:39 +0000
Message-ID: <549221.c5201604430@nixpkgs.nixlore.dev>
In-Reply-To: <549221@nixpkgs.nixlore.dev>
References: <549221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549221#issuecomment-5201604430
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549221`
Commit: `c0b4ea4dc65e09c1c29c73d9202bf72f9bf16789`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python314Packages.tensorrt

  :white_check_mark: 4 packages built:

- cudaPackages.tensorrt
- cudaPackages.tensorrt-samples
- katagoTensorRT
- python313Packages.tensorrt

---

python314Packages.tensorrt
<pre>Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing wheel setup hook
Using wheelUnpackPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
Executing wheelUnpackPhase
cp: cannot stat &#x27;/nix/store/7hg22fhlqlibl433f5winlp6mhsi6ndi-tensorrt-10.16.1.11-source/python/tensorrt-10.16.1.11-cp314-none-linux_x86_64.whl&#x27;: No such file or directory</pre>
