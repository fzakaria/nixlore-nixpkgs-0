From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deltachat2: 0.10.0 -> 1.0.3
Date: Sat, 11 Jul 2026 23:03:11 +0000
Message-ID: <540600.c4949079943@nixpkgs.nixlore.dev>
In-Reply-To: <540600@nixpkgs.nixlore.dev>
References: <540600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540600#issuecomment-4949079943
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540600`
Commit: `a103e2d984019a9887b89e6a07a7be586661ee16`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- adscan
- alpaca
- convertx
- markitdown-mcp
- python313Packages.datashaper
- python313Packages.markitdown
- python313Packages.ydata-profiling
- python314Packages.datashaper
- python314Packages.markitdown
- python314Packages.python-fx

  :white_check_mark: 65 packages built:

- arcanechat-tui
- authentik
- magika (python314Packages.magika)
- python-matter-server
- python313Packages.brother
- python313Packages.dacite
- python313Packages.deltachat2
- python313Packages.gios
- python313Packages.home-assistant-chip-clusters
- python313Packages.home-assistant-chip-core
- python313Packages.igloohome-api
- python313Packages.magika
- python313Packages.matter-python-client
- python313Packages.nettigo-air-monitor
- python313Packages.pyintelliclima
- python313Packages.python-fx
- python313Packages.python-matter-server
- python313Packages.soundcloud-v2
- python313Packages.zadnegoale
- python314Packages.brother
- python314Packages.dacite
- python314Packages.deltachat2
- python314Packages.gios
- python314Packages.home-assistant-chip-clusters
- python314Packages.home-assistant-chip-core
- python314Packages.igloohome-api
- python314Packages.matter-python-client
- python314Packages.nettigo-air-monitor
- python314Packages.pyintelliclima
- python314Packages.python-matter-server
- python314Packages.soundcloud-v2
- python314Packages.zadnegoale
- scdl
- spotdl
- tests.home-assistant-components.alexa
- tests.home-assistant-components.august
- tests.home-assistant-components.automation
- tests.home-assistant-components.brother
- tests.home-assistant-components.cast
- tests.home-assistant-components.cloud
- tests.home-assistant-components.default_config
- tests.home-assistant-components.gios
- tests.home-assistant-components.google_assistant
- tests.home-assistant-components.http
- tests.home-assistant-components.igloohome
- tests.home-assistant-components.intelliclima
- tests.home-assistant-components.loqed
- tests.home-assistant-components.matter
- tests.home-assistant-components.miele
- tests.home-assistant-components.mobile_app
- tests.home-assistant-components.nam
- tests.home-assistant-components.netatmo
- tests.home-assistant-components.onedrive
- tests.home-assistant-components.onedrive_for_business
- tests.home-assistant-components.overseerr
- tests.home-assistant-components.owntracks
- tests.home-assistant-components.plaato
- tests.home-assistant-components.rachio
- tests.home-assistant-components.script
- tests.home-assistant-components.switchbot_cloud
- tests.home-assistant-components.toon
- tests.home-assistant-components.watts
- tests.home-assistant-components.withings
- tests.home-assistant-components.yale
- tests.home-assistant-components.yolink

---

python313Packages.datashaper
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built datashaper-0.0.49-py3-none-any.whl
Finished creating a wheel...
/build/datashaper-0.0.49/dist /build/datashaper-0.0.49
Unpacking to: unpacked/datashaper-0.0.49...OK
Repacking wheel as ./datashaper-0.0.49-py3-none-any.whl...OK
/build/datashaper-0.0.49
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for datashaper-0.0.49-py3-none-any.whl
  - pandas&lt;3.0.0,&gt;=2.2.0 not satisfied by version 3.0.4</pre>

python314Packages.python-fx
<pre>    return _signature_from_callable(obj, sigcls=cls,
                                    follow_wrapper_chains=follow_wrapped,
                                    globals=globals, locals=locals, eval_str=eval_str,
                                    annotation_format=annotation_format)
  File &quot;/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/inspect.py&quot;, line 2512, in _signature_from_callable
    return _signature_from_function(sigcls, obj,
                                    skip_bound_arg=skip_bound_arg,
                                    globals=globals, locals=locals, eval_str=eval_str,
                                    annotation_format=annotation_format)
  File &quot;/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/inspect.py&quot;, line 2335, in _signature_from_function
    annotations = get_annotations(func, globals=globals, locals=locals, eval_str=eval_str,
                                  format=annotation_format)
  File &quot;/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/annotationlib.py&quot;, line 987, in get_annotations
    ann = _get_dunder_annotations(obj)
  File &quot;/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/annotationlib.py&quot;, line 1180, in _get_dunder_annotations
    ann = getattr(obj, &quot;__annotations__&quot;, None)
  File &quot;/nix/store/5h9ffgxq5ba3bsc01xfya827vgiy77hm-python3.14-python-fx-0.3.2/lib/python3.14/site-packages/pyfx/model/common/jsonpath/JSONPathListener.py&quot;, line 106, in __annotate__
    def exitFieldAccessor(self, ctx:JSONPathParser.FieldAccessorContext):
                                    ^^^^^^^^^^^^^^
NameError: name &#x27;JSONPathParser&#x27; is not defined</pre>
