From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sepaxml: 2.6.2 -> 2.7.0
Date: Mon, 08 Sep 2025 21:47:05 +0000
Message-ID: <441166.c3268135378@nixpkgs.nixlore.dev>
In-Reply-To: <441166@nixpkgs.nixlore.dev>
References: <441166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441166#issuecomment-3268135378
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441166`
Commit: `2fa5276435d632355134527a431be9de01b4f380`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- pretix
- pretix.dist

  :white_check_mark: 12 packages built:

- home-assistant-component-tests.fints
- pretix-banktool
- pretix-banktool.dist
- python312Packages.fints
- python312Packages.fints.dist
- python312Packages.sepaxml
- python312Packages.sepaxml.dist
- python313Packages.fints
- python313Packages.fints.dist
- python313Packages.sepaxml
- python313Packages.sepaxml.dist
- saldo

---

Error logs: `x86_64-linux`

pretix
<pre>adding &#x27;pretix-2025.7.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;pretix-2025.7.1.dist-info/METADATA&#x27;
adding &#x27;pretix-2025.7.1.dist-info/WHEEL&#x27;
adding &#x27;pretix-2025.7.1.dist-info/entry_points.txt&#x27;
adding &#x27;pretix-2025.7.1.dist-info/top_level.txt&#x27;
adding &#x27;pretix-2025.7.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built pretix-2025.7.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pretix-2025.7.1...OK
Repacking wheel as ./pretix-2025.7.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 1 minutes 15 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pretix-2025.7.1-py3-none-any.whl
  - sepaxml==2.6.* not satisfied by version 2.7.0</pre>
