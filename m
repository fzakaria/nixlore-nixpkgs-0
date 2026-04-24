From: "imcvampire" <imcvampire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.cli-helpers: build failure
Date: Fri, 24 Apr 2026 14:48:01 +0000
Message-ID: <513102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513102
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Build failure on Darwin

### Steps to reproduce

Just install the package 

### Expected behaviour

Build successfully 

### Screenshots

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/ydwzr9z9rfybdl7ygc69jynsgpp1swr6-python3.13-cli-helpers-2.10.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/a9dadc56bp6qxdy9rcwzdsikarlfcppz-python3.13-cli-helpers-2.10.0-dist
         /nix/store/iii1bb5k17ni4v5cnhpgmb134p9hq9dl-python3.13-cli-helpers-2.10.0
       Last 25 log lines:
       >             ["\x1b[38;5;10ma\x1b[39m", "\x1b[38;5;10mb\x1b[39m"],
       >         ]
       >
       >         output = style_output(
       >             data,
       >             headers,
       >             style=CliStyle,
       >             header_token=Token.Results.Headers,
       >             odd_row_token=Token.Results.OddRows,
       >             even_row_token=Token.Results.EvenRows,
       >         )
       >
       > >       assert (expected_data, expected_headers) == (list(output[0]), output[1])
       > E       AssertionError: assert ([['\x1b[38;5...\x1b[39;00m']) == ([['\x1b[38;5...\x1b[39;00m'])
       > E
       > E         At index 0 diff: [['\x1b[38;5;233;48;5;7m1\x1b[39;49m', '\x1b[38;5;233;48;5;7m2\x1b[39;49m'], ['\x1b[38;5;10ma\x1b[39m', '\x1b[38;5;10mb\x1b[39m']] != [['
       > E
       > E         ...Full output truncated (2 lines hidden), use '-vv' to show
       >
       > tests/tabular_output/test_preprocessors.py:277: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/tabular_output/test_preprocessors.py::test_style_output - AssertionError: assert ([['\x1b[38;5...\x1b[39;00m']) == ([['\x1b[38;5...\x...
       > FAILED tests/tabular_output/test_preprocessors.py::test_style_output_with_newlines - AssertionError: assert ([['\x1b[38;5...\x1b[39;00m']) == ([['\x1b[38;5...\x...
       > FAILED tests/tabular_output/test_preprocessors.py::test_style_output_custom_tokens - AssertionError: assert ([['\x1b[38;5...\x1b[39;00m']) == ([['\x1b[38;5...\x...
       > =================== 3 failed, 82 passed, 2 skipped in 0.90s ====================
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/6nd29kxp0aqh43h9h5f6ffm7l10dk8j1-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/513102
