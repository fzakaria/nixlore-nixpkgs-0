From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gendarme: init at 0.6; init encoders
Date: Tue, 24 Nov 2026 10:35:31 +0000
Message-ID: <484748.c7128984492@nixpkgs.nixlore.dev>
In-Reply-To: <484748@nixpkgs.nixlore.dev>
References: <484748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484748#issuecomment-7128984492
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#484748](https://github.com/NixOS/nixpkgs/pull/484748)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484748`
Commit: [`a9cdb23b5ce2ecba7abf72c4e4e48a1ab013de04`](https://github.com/NixOS/nixpkgs/commit/a9cdb23b5ce2ecba7abf72c4e4e48a1ab013de04) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9cdb23b5ce2ecba7abf72c4e4e48a1ab013de04..pull/484748/head))
Merge: [`8cd12005d1a0efc5d8d4bd3330589d04dce0635b`](https://github.com/NixOS/nixpkgs/commit/8cd12005d1a0efc5d8d4bd3330589d04dce0635b)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/45374947647

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- ocamlPackages.gendarme-json (ocamlPackages_latest.gendarme-json)
- ocamlPackages.gendarme-json.dev (ocamlPackages_latest.gendarme-json.dev)
- ocamlPackages.gendarme-json.doc (ocamlPackages_latest.gendarme-json.doc)
- ocamlPackages.gendarme-json.man (ocamlPackages_latest.gendarme-json.man)
- ocamlPackages.ppx_marshal (ocamlPackages_latest.ppx_marshal)
- ocamlPackages.ppx_marshal.dev (ocamlPackages_latest.ppx_marshal.dev)
- ocamlPackages.ppx_marshal.doc (ocamlPackages_latest.ppx_marshal.doc)
- ocamlPackages.ppx_marshal.man (ocamlPackages_latest.ppx_marshal.man)

  :white_check_mark: 28 packages built:

- ocamlPackages.gendarme (ocamlPackages_latest.gendarme)
- ocamlPackages.gendarme-csv (ocamlPackages_latest.gendarme-csv)
- ocamlPackages.gendarme-csv.dev (ocamlPackages_latest.gendarme-csv.dev)
- ocamlPackages.gendarme-csv.doc (ocamlPackages_latest.gendarme-csv.doc)
- ocamlPackages.gendarme-csv.man (ocamlPackages_latest.gendarme-csv.man)
- ocamlPackages.gendarme-ezjsonm (ocamlPackages_latest.gendarme-ezjsonm)
- ocamlPackages.gendarme-ezjsonm.dev (ocamlPackages_latest.gendarme-ezjsonm.dev)
- ocamlPackages.gendarme-ezjsonm.doc (ocamlPackages_latest.gendarme-ezjsonm.doc)
- ocamlPackages.gendarme-ezjsonm.man (ocamlPackages_latest.gendarme-ezjsonm.man)
- ocamlPackages.gendarme-toml (ocamlPackages_latest.gendarme-toml)
- ocamlPackages.gendarme-toml.dev (ocamlPackages_latest.gendarme-toml.dev)
- ocamlPackages.gendarme-toml.doc (ocamlPackages_latest.gendarme-toml.doc)
- ocamlPackages.gendarme-toml.man (ocamlPackages_latest.gendarme-toml.man)
- ocamlPackages.gendarme-yaml (ocamlPackages_latest.gendarme-yaml)
- ocamlPackages.gendarme-yaml.dev (ocamlPackages_latest.gendarme-yaml.dev)
- ocamlPackages.gendarme-yaml.doc (ocamlPackages_latest.gendarme-yaml.doc)
- ocamlPackages.gendarme-yaml.man (ocamlPackages_latest.gendarme-yaml.man)
- ocamlPackages.gendarme-yojson (ocamlPackages_latest.gendarme-yojson)
- ocamlPackages.gendarme-yojson.dev (ocamlPackages_latest.gendarme-yojson.dev)
- ocamlPackages.gendarme-yojson.doc (ocamlPackages_latest.gendarme-yojson.doc)
- ocamlPackages.gendarme-yojson.man (ocamlPackages_latest.gendarme-yojson.man)
- ocamlPackages.gendarme.dev (ocamlPackages_latest.gendarme.dev)
- ocamlPackages.gendarme.doc (ocamlPackages_latest.gendarme.doc)
- ocamlPackages.gendarme.man (ocamlPackages_latest.gendarme.man)
- ocamlPackages.ppx_marshal_ext (ocamlPackages_latest.ppx_marshal_ext)
- ocamlPackages.ppx_marshal_ext.dev (ocamlPackages_latest.ppx_marshal_ext.dev)
- ocamlPackages.ppx_marshal_ext.doc (ocamlPackages_latest.ppx_marshal_ext.doc)
- ocamlPackages.ppx_marshal_ext.man (ocamlPackages_latest.ppx_marshal_ext.man)

---

Error logs: `x86_64-linux`

ocamlPackages.gendarme-json
<pre>Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
Done: 25% (2/8, 6 left) (jobs: 0)

File &quot;ppx/dune&quot;, line 17, characters 16-33:
17 |  (enabled_if (&lt; %{version:ppxlib} 0.36))
                     ^^^^^^^^^^^^^^^^^
Error: Package &quot;ppxlib&quot; doesn&#x27;t exist in the current project and isn&#x27;t
installed either.
Done: 25% (2/8, 6 left) (jobs: 0)

File &quot;ppx/dune&quot;, line 25, characters 17-34:
25 |  (enabled_if (&gt;= %{version:ppxlib} 0.36))
                      ^^^^^^^^^^^^^^^^^
Error: Package &quot;ppxlib&quot; doesn&#x27;t exist in the current project and isn&#x27;t
installed either.
Done: 25% (2/8, 6 left) (jobs: 0)

Done: 15% (2/13, 11 left, 2 failed) (jobs: 0)
                                             </pre>

ocamlPackages.ppx_marshal
<pre>Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/gyjil0zg26kq805d1sk9hq8yfgz8fqfm-ocaml5.5.2-ppx_marshal-0.6
checking for references to /build/ in /nix/store/gyjil0zg26kq805d1sk9hq8yfgz8fqfm-ocaml5.5.2-ppx_marshal-0.6...
patching script interpreter paths in /nix/store/gyjil0zg26kq805d1sk9hq8yfgz8fqfm-ocaml5.5.2-ppx_marshal-0.6
stripping (with command strip and flags -S -p) in /nix/store/gyjil0zg26kq805d1sk9hq8yfgz8fqfm-ocaml5.5.2-ppx_marshal-0.6/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/yjw4spmlydw0cv38siarj5b8xv1hhg6b-ocaml5.5.2-ppx_marshal-0.6-dev
shrinking /nix/store/yjw4spmlydw0cv38siarj5b8xv1hhg6b-ocaml5.5.2-ppx_marshal-0.6-dev/lib/ocaml/5.5.2/site-lib/ppx_marshal/ppx.exe
shrinking /nix/store/yjw4spmlydw0cv38siarj5b8xv1hhg6b-ocaml5.5.2-ppx_marshal-0.6-dev/lib/ocaml/5.5.2/site-lib/ppx_marshal/ppx_marshal.cmxs
checking for references to /build/ in /nix/store/yjw4spmlydw0cv38siarj5b8xv1hhg6b-ocaml5.5.2-ppx_marshal-0.6-dev...
patching script interpreter paths in /nix/store/yjw4spmlydw0cv38siarj5b8xv1hhg6b-ocaml5.5.2-ppx_marshal-0.6-dev
stripping (with command strip and flags -S -p) in /nix/store/yjw4spmlydw0cv38siarj5b8xv1hhg6b-ocaml5.5.2-ppx_marshal-0.6-dev/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/gm3javqcr79fz7x758dfiykbgp3c0i4v-ocaml5.5.2-ppx_marshal-0.6-man
checking for references to /build/ in /nix/store/gm3javqcr79fz7x758dfiykbgp3c0i4v-ocaml5.5.2-ppx_marshal-0.6-man...
patching script interpreter paths in /nix/store/gm3javqcr79fz7x758dfiykbgp3c0i4v-ocaml5.5.2-ppx_marshal-0.6-man
shrinking RPATHs of ELF executables and libraries in /nix/store/s594gi2yk633yl4l14b01jc74zavslvq-ocaml5.5.2-ppx_marshal-0.6-doc
checking for references to /build/ in /nix/store/s594gi2yk633yl4l14b01jc74zavslvq-ocaml5.5.2-ppx_marshal-0.6-doc...
patching script interpreter paths in /nix/store/s594gi2yk633yl4l14b01jc74zavslvq-ocaml5.5.2-ppx_marshal-0.6-doc
ERROR: noBrokenSymlinks: the symlink /nix/store/gyjil0zg26kq805d1sk9hq8yfgz8fqfm-ocaml5.5.2-ppx_marshal-0.6/bin/ppx points to a missing target: /nix/store/gyjil0zg26kq805d1sk9hq8yfgz8fqfm-ocaml5.5.2-ppx_marshal-0.6/lib/ocaml/5.5.2/site-lib/ppx_marshal/ppx.exe
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- ocamlPackages.gendarme-json (ocamlPackages_latest.gendarme-json)
- ocamlPackages.gendarme-json.dev (ocamlPackages_latest.gendarme-json.dev)
- ocamlPackages.gendarme-json.doc (ocamlPackages_latest.gendarme-json.doc)
- ocamlPackages.gendarme-json.man (ocamlPackages_latest.gendarme-json.man)
- ocamlPackages.ppx_marshal (ocamlPackages_latest.ppx_marshal)
- ocamlPackages.ppx_marshal.dev (ocamlPackages_latest.ppx_marshal.dev)
- ocamlPackages.ppx_marshal.doc (ocamlPackages_latest.ppx_marshal.doc)
- ocamlPackages.ppx_marshal.man (ocamlPackages_latest.ppx_marshal.man)

  :white_check_mark: 28 packages built:

- ocamlPackages.gendarme (ocamlPackages_latest.gendarme)
- ocamlPackages.gendarme-csv (ocamlPackages_latest.gendarme-csv)
- ocamlPackages.gendarme-csv.dev (ocamlPackages_latest.gendarme-csv.dev)
- ocamlPackages.gendarme-csv.doc (ocamlPackages_latest.gendarme-csv.doc)
- ocamlPackages.gendarme-csv.man (ocamlPackages_latest.gendarme-csv.man)
- ocamlPackages.gendarme-ezjsonm (ocamlPackages_latest.gendarme-ezjsonm)
- ocamlPackages.gendarme-ezjsonm.dev (ocamlPackages_latest.gendarme-ezjsonm.dev)
- ocamlPackages.gendarme-ezjsonm.doc (ocamlPackages_latest.gendarme-ezjsonm.doc)
- ocamlPackages.gendarme-ezjsonm.man (ocamlPackages_latest.gendarme-ezjsonm.man)
- ocamlPackages.gendarme-toml (ocamlPackages_latest.gendarme-toml)
- ocamlPackages.gendarme-toml.dev (ocamlPackages_latest.gendarme-toml.dev)
- ocamlPackages.gendarme-toml.doc (ocamlPackages_latest.gendarme-toml.doc)
- ocamlPackages.gendarme-toml.man (ocamlPackages_latest.gendarme-toml.man)
- ocamlPackages.gendarme-yaml (ocamlPackages_latest.gendarme-yaml)
- ocamlPackages.gendarme-yaml.dev (ocamlPackages_latest.gendarme-yaml.dev)
- ocamlPackages.gendarme-yaml.doc (ocamlPackages_latest.gendarme-yaml.doc)
- ocamlPackages.gendarme-yaml.man (ocamlPackages_latest.gendarme-yaml.man)
- ocamlPackages.gendarme-yojson (ocamlPackages_latest.gendarme-yojson)
- ocamlPackages.gendarme-yojson.dev (ocamlPackages_latest.gendarme-yojson.dev)
- ocamlPackages.gendarme-yojson.doc (ocamlPackages_latest.gendarme-yojson.doc)
- ocamlPackages.gendarme-yojson.man (ocamlPackages_latest.gendarme-yojson.man)
- ocamlPackages.gendarme.dev (ocamlPackages_latest.gendarme.dev)
- ocamlPackages.gendarme.doc (ocamlPackages_latest.gendarme.doc)
- ocamlPackages.gendarme.man (ocamlPackages_latest.gendarme.man)
- ocamlPackages.ppx_marshal_ext (ocamlPackages_latest.ppx_marshal_ext)
- ocamlPackages.ppx_marshal_ext.dev (ocamlPackages_latest.ppx_marshal_ext.dev)
- ocamlPackages.ppx_marshal_ext.doc (ocamlPackages_latest.ppx_marshal_ext.doc)
- ocamlPackages.ppx_marshal_ext.man (ocamlPackages_latest.ppx_marshal_ext.man)

---

Error logs: `aarch64-linux`

ocamlPackages.gendarme-json
<pre>Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
Scanned 0 directories

Done: 33% (1/3, 2 left) (jobs: 0)

File &quot;ppx/dune&quot;, line 17, characters 16-33:
17 |  (enabled_if (&lt; %{version:ppxlib} 0.36))
                     ^^^^^^^^^^^^^^^^^
Error: Package &quot;ppxlib&quot; doesn&#x27;t exist in the current project and isn&#x27;t
installed either.
Done: 33% (1/3, 2 left) (jobs: 0)

File &quot;ppx/dune&quot;, line 25, characters 17-34:
25 |  (enabled_if (&gt;= %{version:ppxlib} 0.36))
                      ^^^^^^^^^^^^^^^^^
Error: Package &quot;ppxlib&quot; doesn&#x27;t exist in the current project and isn&#x27;t
installed either.
Done: 33% (1/3, 2 left) (jobs: 0)
                                 </pre>

ocamlPackages.ppx_marshal
<pre>Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/2xn7h1rdjrhijlv2h220174xaczwf47x-ocaml5.5.2-ppx_marshal-0.6
checking for references to /build/ in /nix/store/2xn7h1rdjrhijlv2h220174xaczwf47x-ocaml5.5.2-ppx_marshal-0.6...
patching script interpreter paths in /nix/store/2xn7h1rdjrhijlv2h220174xaczwf47x-ocaml5.5.2-ppx_marshal-0.6
stripping (with command strip and flags -S -p) in /nix/store/2xn7h1rdjrhijlv2h220174xaczwf47x-ocaml5.5.2-ppx_marshal-0.6/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/hjz2amygkgwfynd3yi02hcrpdwm9mmgw-ocaml5.5.2-ppx_marshal-0.6-dev
shrinking /nix/store/hjz2amygkgwfynd3yi02hcrpdwm9mmgw-ocaml5.5.2-ppx_marshal-0.6-dev/lib/ocaml/5.5.2/site-lib/ppx_marshal/ppx.exe
shrinking /nix/store/hjz2amygkgwfynd3yi02hcrpdwm9mmgw-ocaml5.5.2-ppx_marshal-0.6-dev/lib/ocaml/5.5.2/site-lib/ppx_marshal/ppx_marshal.cmxs
checking for references to /build/ in /nix/store/hjz2amygkgwfynd3yi02hcrpdwm9mmgw-ocaml5.5.2-ppx_marshal-0.6-dev...
patching script interpreter paths in /nix/store/hjz2amygkgwfynd3yi02hcrpdwm9mmgw-ocaml5.5.2-ppx_marshal-0.6-dev
stripping (with command strip and flags -S -p) in /nix/store/hjz2amygkgwfynd3yi02hcrpdwm9mmgw-ocaml5.5.2-ppx_marshal-0.6-dev/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/v182f2qgwwf9gbqmmhqwjpanljpipm24-ocaml5.5.2-ppx_marshal-0.6-man
checking for references to /build/ in /nix/store/v182f2qgwwf9gbqmmhqwjpanljpipm24-ocaml5.5.2-ppx_marshal-0.6-man...
patching script interpreter paths in /nix/store/v182f2qgwwf9gbqmmhqwjpanljpipm24-ocaml5.5.2-ppx_marshal-0.6-man
shrinking RPATHs of ELF executables and libraries in /nix/store/9kl8ajlkaz5q5gs00rz2y0glc8di4bgy-ocaml5.5.2-ppx_marshal-0.6-doc
checking for references to /build/ in /nix/store/9kl8ajlkaz5q5gs00rz2y0glc8di4bgy-ocaml5.5.2-ppx_marshal-0.6-doc...
patching script interpreter paths in /nix/store/9kl8ajlkaz5q5gs00rz2y0glc8di4bgy-ocaml5.5.2-ppx_marshal-0.6-doc
ERROR: noBrokenSymlinks: the symlink /nix/store/2xn7h1rdjrhijlv2h220174xaczwf47x-ocaml5.5.2-ppx_marshal-0.6/bin/ppx points to a missing target: /nix/store/2xn7h1rdjrhijlv2h220174xaczwf47x-ocaml5.5.2-ppx_marshal-0.6/lib/ocaml/5.5.2/site-lib/ppx_marshal/ppx.exe
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- ocamlPackages.gendarme-json (ocamlPackages_latest.gendarme-json)
- ocamlPackages.gendarme-json.dev (ocamlPackages_latest.gendarme-json.dev)
- ocamlPackages.gendarme-json.doc (ocamlPackages_latest.gendarme-json.doc)
- ocamlPackages.gendarme-json.man (ocamlPackages_latest.gendarme-json.man)
- ocamlPackages.ppx_marshal (ocamlPackages_latest.ppx_marshal)
- ocamlPackages.ppx_marshal.dev (ocamlPackages_latest.ppx_marshal.dev)
- ocamlPackages.ppx_marshal.doc (ocamlPackages_latest.ppx_marshal.doc)
- ocamlPackages.ppx_marshal.man (ocamlPackages_latest.ppx_marshal.man)

  :white_check_mark: 28 packages built:

- ocamlPackages.gendarme (ocamlPackages_latest.gendarme)
- ocamlPackages.gendarme-csv (ocamlPackages_latest.gendarme-csv)
- ocamlPackages.gendarme-csv.dev (ocamlPackages_latest.gendarme-csv.dev)
- ocamlPackages.gendarme-csv.doc (ocamlPackages_latest.gendarme-csv.doc)
- ocamlPackages.gendarme-csv.man (ocamlPackages_latest.gendarme-csv.man)
- ocamlPackages.gendarme-ezjsonm (ocamlPackages_latest.gendarme-ezjsonm)
- ocamlPackages.gendarme-ezjsonm.dev (ocamlPackages_latest.gendarme-ezjsonm.dev)
- ocamlPackages.gendarme-ezjsonm.doc (ocamlPackages_latest.gendarme-ezjsonm.doc)
- ocamlPackages.gendarme-ezjsonm.man (ocamlPackages_latest.gendarme-ezjsonm.man)
- ocamlPackages.gendarme-toml (ocamlPackages_latest.gendarme-toml)
- ocamlPackages.gendarme-toml.dev (ocamlPackages_latest.gendarme-toml.dev)
- ocamlPackages.gendarme-toml.doc (ocamlPackages_latest.gendarme-toml.doc)
- ocamlPackages.gendarme-toml.man (ocamlPackages_latest.gendarme-toml.man)
- ocamlPackages.gendarme-yaml (ocamlPackages_latest.gendarme-yaml)
- ocamlPackages.gendarme-yaml.dev (ocamlPackages_latest.gendarme-yaml.dev)
- ocamlPackages.gendarme-yaml.doc (ocamlPackages_latest.gendarme-yaml.doc)
- ocamlPackages.gendarme-yaml.man (ocamlPackages_latest.gendarme-yaml.man)
- ocamlPackages.gendarme-yojson (ocamlPackages_latest.gendarme-yojson)
- ocamlPackages.gendarme-yojson.dev (ocamlPackages_latest.gendarme-yojson.dev)
- ocamlPackages.gendarme-yojson.doc (ocamlPackages_latest.gendarme-yojson.doc)
- ocamlPackages.gendarme-yojson.man (ocamlPackages_latest.gendarme-yojson.man)
- ocamlPackages.gendarme.dev (ocamlPackages_latest.gendarme.dev)
- ocamlPackages.gendarme.doc (ocamlPackages_latest.gendarme.doc)
- ocamlPackages.gendarme.man (ocamlPackages_latest.gendarme.man)
- ocamlPackages.ppx_marshal_ext (ocamlPackages_latest.ppx_marshal_ext)
- ocamlPackages.ppx_marshal_ext.dev (ocamlPackages_latest.ppx_marshal_ext.dev)
- ocamlPackages.ppx_marshal_ext.doc (ocamlPackages_latest.ppx_marshal_ext.doc)
- ocamlPackages.ppx_marshal_ext.man (ocamlPackages_latest.ppx_marshal_ext.man)

---

Error logs: `aarch64-darwin`

ocamlPackages.gendarme-json
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Warning: Cache directories could not be created: Operation not permitted;
disabling cache
Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
File &quot;ppx/dune&quot;, line 17, characters 16-33:
17 |  (enabled_if (&lt; %{version:ppxlib} 0.36))
                     ^^^^^^^^^^^^^^^^^
Error: Package &quot;ppxlib&quot; doesn&#x27;t exist in the current project and isn&#x27;t
installed either.
File &quot;ppx/dune&quot;, line 25, characters 17-34:
25 |  (enabled_if (&gt;= %{version:ppxlib} 0.36))
                      ^^^^^^^^^^^^^^^^^
Error: Package &quot;ppxlib&quot; doesn&#x27;t exist in the current project and isn&#x27;t
installed either.
Done: 15% (2/13, 11 left, 2 failed) (jobs: 0)

Done: 38% (5/13, 8 left, 2 failed) (jobs: 0)
                                            </pre>

ocamlPackages.ppx_marshal
<pre>Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Warning: Cache directories could not be created: Operation not permitted;
disabling cache
Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-6304-3201261077/ in /nix/store/h09chbmvxgsay0iciajprz3ilxq8ailq-ocaml5.5.2-ppx_marshal-0.6...
patching script interpreter paths in /nix/store/h09chbmvxgsay0iciajprz3ilxq8ailq-ocaml5.5.2-ppx_marshal-0.6
stripping (with command strip and flags -S) in /nix/store/h09chbmvxgsay0iciajprz3ilxq8ailq-ocaml5.5.2-ppx_marshal-0.6/bin
checking for references to /nix/build/nix-6304-3201261077/ in /nix/store/x2lf73jx3bghfc0kgz2mlf7gdf8avb2r-ocaml5.5.2-ppx_marshal-0.6-dev...
patching script interpreter paths in /nix/store/x2lf73jx3bghfc0kgz2mlf7gdf8avb2r-ocaml5.5.2-ppx_marshal-0.6-dev
stripping (with command strip and flags -S) in /nix/store/x2lf73jx3bghfc0kgz2mlf7gdf8avb2r-ocaml5.5.2-ppx_marshal-0.6-dev/lib
checking for references to /nix/build/nix-6304-3201261077/ in /nix/store/ii2k5399m09x09v4g5i006pp7zxiqb2h-ocaml5.5.2-ppx_marshal-0.6-man...
patching script interpreter paths in /nix/store/ii2k5399m09x09v4g5i006pp7zxiqb2h-ocaml5.5.2-ppx_marshal-0.6-man
checking for references to /nix/build/nix-6304-3201261077/ in /nix/store/ksw6c4ri0vvngisbsnixh1sx7dqzkj9p-ocaml5.5.2-ppx_marshal-0.6-doc...
patching script interpreter paths in /nix/store/ksw6c4ri0vvngisbsnixh1sx7dqzkj9p-ocaml5.5.2-ppx_marshal-0.6-doc
ERROR: noBrokenSymlinks: the symlink /nix/store/h09chbmvxgsay0iciajprz3ilxq8ailq-ocaml5.5.2-ppx_marshal-0.6/bin/ppx points to a missing target: /nix/store/h09chbmvxgsay0iciajprz3ilxq8ailq-ocaml5.5.2-ppx_marshal-0.6/lib/ocaml/5.5.2/site-lib/ppx_marshal/ppx.exe
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>
