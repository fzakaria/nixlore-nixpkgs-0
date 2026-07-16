From: "GwendalBeaumont" <GwendalBeaumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlivePackages.minted: Cannot build LaTeX pdf
Date: Thu, 16 Jul 2026 06:58:39 +0000
Message-ID: <542483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542483
X-GitHub-Login: GwendalBeaumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I cannot build any LaTeX document that uses the `minted` package. I use the `texliveFull` version of TeXLive.

### Steps to reproduce

- Set your nixpkgs version to unstable
- Open a LaTeX project that uses `minted`
- Try to build the pdf with `latexmk -pdf`

### Expected behaviour

The PDF should build.

### Screenshots

_No response_

### Relevant log output
```console
File "/nix/store/swdqkrwhw3fak8jf7zh4gmq938ja6jnr-minted-3.7.0/bin/latexminted", line 373, in <module>
    main()
    ~~~~^^
  File "/nix/store/1h4g9gk2dywwigh2rdchjm3mpdlzm27q-minted-3.7.0-tex/scripts/minted/latexminted-0.6.0-py3-none-any.whl/latexminted/cmdline.py", line 148, in main
    parser.add_command('batch', help='Batch process highlight, styledef, and clean', func=batch)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/1h4g9gk2dywwigh2rdchjm3mpdlzm27q-minted-3.7.0-tex/scripts/minted/latexminted-0.6.0-py3-none-any.whl/latexminted/cmdline.py", line 41, in add_command
    parser = self._command_subparsers.add_parser(name, help=help)
  File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/argparse.py", line 1272, in add_parser
    parser = self._parser_class(**kwargs)
TypeError: ArgParser.__init__() got an unexpected keyword argument 'color'
system returned with code 256


! Package minted Error: minted v3+ executable is not installed, is not added to
 PATH, or is not permitted with restricted shell escape; or MiKTeX is being use
d with -aux-directory or -output-directory without setting a TEXMF_OUTPUT_DIREC
TORY environment variable.

See the minted package documentation for explanation.
Type  H <return>  for immediate help.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260705.d407951`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/ifpab9hxqmk2biwy594da8ipxzsp3y4s-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/542483
