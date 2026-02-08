From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: poezio: ModuleNotFoundError: No module named 'pipes'
Date: Sun, 08 Feb 2026 23:18:02 +0000
Message-ID: <488520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488520
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When starting `poezio`, I see a warning and a fatal error:
```
❯ poezio
/nix/store/ics38ch9cpa137w3sph4q6vj9rmxg5zk-poezio-0.14/lib/python3.13/site-packages/poezio/args.py:4: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.
  import pkg_resources
Traceback (most recent call last):
  File "/nix/store/ics38ch9cpa137w3sph4q6vj9rmxg5zk-poezio-0.14/bin/.poezio-wrapped", line 9, in <module>
    sys.exit(run())
             ~~~^^
  File "/nix/store/ics38ch9cpa137w3sph4q6vj9rmxg5zk-poezio-0.14/lib/python3.13/site-packages/poezio/__main__.py", line 8, in run
    main()
    ~~~~^^
  File "/nix/store/ics38ch9cpa137w3sph4q6vj9rmxg5zk-poezio-0.14/lib/python3.13/site-packages/poezio/poezio.py", line 107, in main
    from poezio.core.core import Core
  File "/nix/store/ics38ch9cpa137w3sph4q6vj9rmxg5zk-poezio-0.14/lib/python3.13/site-packages/poezio/core/core.py", line 14, in <module>
    import pipes
ModuleNotFoundError: No module named 'pipes'
```
### Steps to reproduce

1. Set `environment.systemPackages = [ pkgs.poezio ];` in your NixOS configuration and switch systems
2. Run `poezio`

### Expected behaviour

Starts without error

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

v0.15 has been released last year: https://blog.mathieui.net/poezio-0-15.html
NixOS will be updated by https://github.com/NixOS/nixpkgs/pull/484918

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.9, NixOS, 25.11 (Xantusia), 25.11.20260207.23d72da`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/99f9ksfwybf3naavcfs42wjyssqiliq5-source`

### Notify maintainers

Unmaintained.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488520
