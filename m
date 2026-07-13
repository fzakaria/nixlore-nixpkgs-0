From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.opensfm: odm-4-unstable-2026-07-01 -> 0.5.1-unstable-2026-07-13
Date: Mon, 13 Jul 2026 19:41:21 +0000
Message-ID: <436700.c4961931059@nixpkgs.nixlore.dev>
In-Reply-To: <436700@nixpkgs.nixlore.dev>
References: <436700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436700#issuecomment-4961931059
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436700 --package python313Packages.opensfm.tests --package python314Packages.opensfm.tests`
Commit: `f3a062f38fa84802d05149fdd8e3c1db141d9c35`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.opensfm.tests.integration-test-berlin
- python314Packages.opensfm.tests.integration-test-lund

  :white_check_mark: 2 packages built:

- python313Packages.opensfm.tests.integration-test-berlin
- python313Packages.opensfm.tests.integration-test-lund

---

python314Packages.opensfm.tests.integration-test-berlin
<pre>  File &quot;/nix/store/hhsxyn00nc1vr8h1cipck8rx50258bm7-python3.14-opensfm-odm-4-unstable-2026-07-13/lib/python3.14/site-packages/opensfm/commands/command_runner.py&quot;, line 46, in command_runner
    command.run(data, args)
    ~~~~~~~~~~~^^^^^^^^^^^^
  File &quot;/nix/store/hhsxyn00nc1vr8h1cipck8rx50258bm7-python3.14-opensfm-odm-4-unstable-2026-07-13/lib/python3.14/site-packages/opensfm/commands/command.py&quot;, line 16, in run
    self.run_impl(data, args)
    ~~~~~~~~~~~~~^^^^^^^^^^^^
  File &quot;/nix/store/hhsxyn00nc1vr8h1cipck8rx50258bm7-python3.14-opensfm-odm-4-unstable-2026-07-13/lib/python3.14/site-packages/opensfm/commands/create_tracks.py&quot;, line 15, in run_impl
    create_tracks.run_dataset(dataset)
    ~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/hhsxyn00nc1vr8h1cipck8rx50258bm7-python3.14-opensfm-odm-4-unstable-2026-07-13/lib/python3.14/site-packages/opensfm/actions/create_tracks.py&quot;, line 16, in run_dataset
    matches = tracking.load_matches(data, data.images())
  File &quot;/nix/store/hhsxyn00nc1vr8h1cipck8rx50258bm7-python3.14-opensfm-odm-4-unstable-2026-07-13/lib/python3.14/site-packages/opensfm/tracking.py&quot;, line 62, in load_matches
    im1_matches = dataset.load_matches(im1)
  File &quot;/nix/store/hhsxyn00nc1vr8h1cipck8rx50258bm7-python3.14-opensfm-odm-4-unstable-2026-07-13/lib/python3.14/site-packages/opensfm/dataset.py&quot;, line 382, in load_matches
    matches = MatchingUnpickler(BytesIO(gzip.decompress(fin.read()))).load()
  File &quot;/nix/store/hhsxyn00nc1vr8h1cipck8rx50258bm7-python3.14-opensfm-odm-4-unstable-2026-07-13/lib/python3.14/site-packages/opensfm/dataset.py&quot;, line 376, in find_class
    raise pickle.UnpicklingError(
        &quot;global &#x27;%s.%s&#x27; is forbidden&quot; % (module, name)
    )
_pickle.UnpicklingError: global &#x27;numpy._core.numeric._frombuffer&#x27; is forbidden</pre>
