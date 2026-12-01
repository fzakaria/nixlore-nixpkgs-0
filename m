From: "MishowHD" <MishowHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.angr
Date: Tue, 01 Dec 2026 11:06:31 +0000
Message-ID: <596060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596060
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

just trying to install angr, it fail to build

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/d3v8hmkphjb9jh0j18m302q30ibxfs6g-python3.14-angr-10.0.7.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/hbax5g39bns3npjqwy43jdjzvgqagzib-python3.14-angr-10.0.7-dist
         /nix/store/qhk8dbkmx0wlrji015vni9vlqq349zak-python3.14-angr-10.0.7
       Last 25 log lines:
       >     typedef long time_t;
       >     ^^^^^^^^^^^^^^^^^^^^
       >     ...<9 lines>...
       >     };
       >     ^^
       >     """)
       >     ^^^^
       >   File "/nix/store/qhk8dbkmx0wlrji015vni9vlqq349zak-python3.14-angr-10.0.7/lib/python3.14/site-packages/angr/sim_type.py", line 4064, in parse_types
       >     return parse_file(defn, predefined_types=predefined_types, arch=arch)[1]
       >            ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/qhk8dbkmx0wlrji015vni9vlqq349zak-python3.14-angr-10.0.7/lib/python3.14/site-packages/angr/sim_type.py", line 4090, in parse_file
       >     node = pycparser.c_parser.CParser().parse(defn, scope_stack=_make_scope(predefined_types))
       >   File "/nix/store/qhk8dbkmx0wlrji015vni9vlqq349zak-python3.14-angr-10.0.7/lib/python3.14/site-packages/angr/sim_type.py", line 4190, in parse
       >     ast = self._parse_translation_unit_or_empty()
       >   File "/nix/store/0l1nqn9p92rzjkv84b9zmbw13iiqy3xp-python3.14-pycparser-3.12/lib/python3.14/site-packages/pycparser/c_parser.py", line 779, in _parse_translation_unit_or_empty
       >     if self._peek() is None:
       >        ~~~~~~~~~~^^
       >   File "/nix/store/0l1nqn9p92rzjkv84b9zmbw13iiqy3xp-python3.14-pycparser-3.12/lib/python3.14/site-packages/pycparser/c_parser.py", line 492, in _peek
       >     tok = self._tokens.peek(k)
       >   File "/nix/store/0l1nqn9p92rzjkv84b9zmbw13iiqy3xp-python3.14-pycparser-3.12/lib/python3.14/site-packages/pycparser/c_parser.py", line 2703, in peek
       >     self._fill(k)
       >     ~~~~~~~~~~^^^
       >   File "/nix/store/0l1nqn9p92rzjkv84b9zmbw13iiqy3xp-python3.14-pycparser-3.12/lib/python3.14/site-packages/pycparser/c_parser.py", line 2727, in _fill
       >     tok = self._read_token()
       > TypeError: 'CLexer' object is not callable
       For full logs, run:
         nix log /nix/store/d3v8hmkphjb9jh0j18m302q30ibxfs6g-python3.14-angr-10.0.7.drv
error: Cannot build '/nix/store/fq1apv08zj6p2sqhc8h8cw5vrna4pqcd-python3-3.14.10-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cclmvj6sjfgyg0wxhilp901b0d3b581m-python3-3.14.10-env
error: Cannot build '/nix/store/gayk1c31ls4sn28jb5hfynyfs293ngnr-nix-shell-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9c660qa6d4f01g955pcw12qr84b4ab9z-nix-shell-env
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.6, NixOS, 27.05 (Axolotl), 27.05.20261129.e713fda`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/br706si4f8pzjms39n16gnwfbr6qmika-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596060
