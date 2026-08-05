From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] py-spy: cleanup, fix
Date: Wed, 05 Aug 2026 07:21:37 +0000
Message-ID: <549340.c5188802971@nixpkgs.nixlore.dev>
In-Reply-To: <549340@nixpkgs.nixlore.dev>
References: <549340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549340#issuecomment-5188802971
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549340`
Commit: `2bf0e25ac62426473c58ab049e7bde5ce20e17d2`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.kserve

  :white_check_mark: 1 package built:

- py-spy

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python313Packages.kserve

  :white_check_mark: 1 package built:

- py-spy

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- py-spy

---

python313Packages.kserve
<pre>adding &#x27;kserve/utils/inference_client_factory.py&#x27;
adding &#x27;kserve/utils/numpy_codec.py&#x27;
adding &#x27;kserve/utils/utils.py&#x27;
adding &#x27;kserve-0.19.0.dist-info/METADATA&#x27;
adding &#x27;kserve-0.19.0.dist-info/WHEEL&#x27;
adding &#x27;kserve-0.19.0.dist-info/top_level.txt&#x27;
adding &#x27;kserve-0.19.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built kserve-0.19.0-py3-none-any.whl
Finished creating a wheel...
/build/source/python/kserve/dist /build/source/python/kserve
Unpacking to: unpacked/kserve-0.19.0...OK
Repacking wheel as ./kserve-0.19.0-py3-none-any.whl...OK
/build/source/python/kserve
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for kserve-0.19.0-py3-none-any.whl
  - pandas&lt;3.0.0,&gt;=2.2.0 not satisfied by version 3.0.4</pre>
