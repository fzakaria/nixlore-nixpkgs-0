From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mercantile
Date: Sat, 25 Oct 2025 21:53:25 +0000
Message-ID: <455652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455652
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Building mercantile with python 3.12 has a lot of test failures:

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/311266343

### Relevant log output
```console
tests/test_cli.py:371: AssertionError
=========================== short test summary info ============================
FAILED tests/test_cli.py::test_cli_shapes_failure - assert 1 == 2
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_shapes - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_shapes_compact - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_shapes_indentation - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_shapes_collect - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_tiles_bad_bounds - assert 1 == 2
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_bounding_tile_bad_bounds - assert 1 == 2
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_tiles_no_bounds - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_tiles_multi_bounds - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_tiles_multi_bounds_seq - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_bounding_tile - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_bounding_tile_bbox - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_bounding_tile2 - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_multi_bounding_tile - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_multi_bounding_tile_seq - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_tiles_bounding_tiles_z0 - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_tiles_bounding_tiles_seq - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_tiles_implicit_stdin - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_tiles_geosjon - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_bounding_tile_geosjon - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_parent_failure - assert 1 == 2
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_parent - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_parent_depth - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_parent_multidepth - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_children - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_neighbors - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_strict_overlap_contain - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_tiles_seq - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_tiles_points - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_tiles_point_geojson - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_quadkey_from_tiles - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_quadkey_from_quadkeys - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
FAILED tests/test_cli.py::test_cli_quadkey_from_mixed - assert 1 == 0
 +  where 1 = <Result SystemExit(1)>.exit_code
======================== 33 failed, 103 passed in 2.38s ========================
```
### Additional context

_No response_

### System metadata
```
 - system: `"aarch64-linux"`
 - host os: `Linux 6.15.10-asahi, NixOS, 25.11 (Xantusia), 25.11pre880095.5e2a59a5b1a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/c1fa8wjqki6ki11wsqzjwwvl34mqgqkh-nixos/nixos`
```
### Notify maintainers

@sikmir @GaetanLepage

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/455652
