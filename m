From: "michelealbrigo" <michelealbrigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pdfarranger
Date: Wed, 08 Oct 2025 07:46:28 +0000
Message-ID: <449804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449804
X-GitHub-Login: michelealbrigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```
config = {
    environment = {
      systemPackages = with pkgs; [
        pdfarranger
      ];
    };
  };
```

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/309650764

### Relevant log output

```console
error: Cannot build '/nix/store/6f75j9nlhx4zi8vcdrr07p2y82cw3pm0-python3.13-img2pdf-0.6.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/6gvql2vzxjhs3z6kph7j9pb1bv9q32kv-python3.13-img2pdf-0.6.1
         /nix/store/j47fyx433md9ygkvmk8wln4jl4rsdzyj-python3.13-img2pdf-0.6.1-dist
       Last 25 log lines:
       > ERROR src/img2pdf_test.py::test_date[internal-Fri, 05 Feb 2021 17:49:00 +0100-Europe/Berlin-True] - AssertionError: assert 'resolution' not in {'backgroundColor': '#FFFFFFFFFF...
       > ERROR src/img2pdf_test.py::test_date[internal-Fri, 05 Feb 2021 17:49:00 +0100-Europe/Berlin-False] - AssertionError: assert 'resolution' not in {'backgroundColor': '#FFFFFFFFFF...
       > ERROR src/img2pdf_test.py::test_date[internal-Fri, 05 Feb 2021 17:49:00 +0100-GMT+12-True] - AssertionError: assert 'resolution' not in {'backgroundColor': '#FFFFFFFFFF...
       > ERROR src/img2pdf_test.py::test_date[internal-Fri, 05 Feb 2021 17:49:00 +0100-GMT+12-False] - AssertionError: assert 'resolution' not in {'backgroundColor': '#FFFFFFFFFF...
       > ERROR src/img2pdf_test.py::test_date[internal-last year 12:00-Europe/Berlin-True] - AssertionError: assert 'resolution' not in {'backgroundColor': '#FFFFFFFFFF...
       > ERROR src/img2pdf_test.py::test_date[internal-last year 12:00-Europe/Berlin-False] - AssertionError: assert 'resolution' not in {'backgroundColor': '#FFFFFFFFFF...
       > ERROR src/img2pdf_test.py::test_date[internal-last year 12:00-GMT+12-True] - AssertionError: assert 'resolution' not in {'backgroundColor': '#FFFFFFFFFF...
       > ERROR src/img2pdf_test.py::test_date[internal-last year 12:00-GMT+12-False] - AssertionError: assert 'resolution' not in {'backgroundColor': '#FFFFFFFFFF...
       > ERROR src/img2pdf_test.py::test_date[pikepdf-2021-02-05 17:49:00-Europe/Berlin-True] - AssertionError: assert 'resolution' not in {'backgroundColor': '#FFFFFFFFFF...
       > ERROR src/img2pdf_test.py::test_date[pikepdf-2021-02-05 17:49:00-Europe/Berlin-False] - AssertionError: assert 'resolution' not in {'backgroundColor': '#FFFFFFFFFF...
       > ERROR src/img2pdf_test.py::test_date[pikepdf-2021-02-05 17:49:00-GMT+12-True] - AssertionError: assert 'resolution' not in {'backgroundColor': '#FFFFFFFFFF...
       > ERROR src/img2pdf_test.py::test_date[pikepdf-2021-02-05 17:49:00-GMT+12-False] - AssertionError: assert 'resolution' not in {'backgroundColor': '#FFFFFFFFFF...
       > ERROR src/img2pdf_test.py::test_date[pikepdf-2021-02-05T17:49:00-Europe/Berlin-True] - AssertionError: assert 'resolution' not in {'backgroundColor': '#FFFFFFFFFF...
       > ERROR src/img2pdf_test.py::test_date[pikepdf-2021-02-05T17:49:00-Europe/Berlin-False] - AssertionError: assert 'resolution' not in {'backgroundColor': '#FFFFFFFFFF...
       > ERROR src/img2pdf_test.py::test_date[pikepdf-2021-02-05T17:49:00-GMT+12-True] - AssertionError: assert 'resolution' not in {'backgroundColor': '#FFFFFFFFFF...
       > ERROR src/img2pdf_test.py::test_date[pikepdf-2021-02-05T17:49:00-GMT+12-False] - AssertionError: assert 'resolution' not in {'backgroundColor': '#FFFFFFFFFF...
       > ERROR src/img2pdf_test.py::test_date[pikepdf-Fri, 05 Feb 2021 17:49:00 +0100-Europe/Berlin-True] - AssertionError: assert 'resolution' not in {'backgroundColor': '#FFFFFFFFFF...
       > ERROR src/img2pdf_test.py::test_date[pikepdf-Fri, 05 Feb 2021 17:49:00 +0100-Europe/Berlin-False] - AssertionError: assert 'resolution' not in {'backgroundColor': '#FFFFFFFFFF...
       > ERROR src/img2pdf_test.py::test_date[pikepdf-Fri, 05 Feb 2021 17:49:00 +0100-GMT+12-True] - AssertionError: assert 'resolution' not in {'backgroundColor': '#FFFFFFFFFF...
       > ERROR src/img2pdf_test.py::test_date[pikepdf-Fri, 05 Feb 2021 17:49:00 +0100-GMT+12-False] - AssertionError: assert 'resolution' not in {'backgroundColor': '#FFFFFFFFFF...
       > ERROR src/img2pdf_test.py::test_date[pikepdf-last year 12:00-Europe/Berlin-True] - AssertionError: assert 'resolution' not in {'backgroundColor': '#FFFFFFFFFF...
       > ERROR src/img2pdf_test.py::test_date[pikepdf-last year 12:00-Europe/Berlin-False] - AssertionError: assert 'resolution' not in {'backgroundColor': '#FFFFFFFFFF...
       > ERROR src/img2pdf_test.py::test_date[pikepdf-last year 12:00-GMT+12-True] - AssertionError: assert 'resolution' not in {'backgroundColor': '#FFFFFFFFFF...
       > ERROR src/img2pdf_test.py::test_date[pikepdf-last year 12:00-GMT+12-False] - AssertionError: assert 'resolution' not in {'backgroundColor': '#FFFFFFFFFF...
       > ==== 278 passed, 24 skipped, 18 deselected, 2 warnings, 34 errors in 15.35s ====
       For full logs, run:
         nix log /nix/store/6f75j9nlhx4zi8vcdrr07p2y82cw3pm0-python3.13-img2pdf-0.6.1.drv
error: Cannot build '/nix/store/lbb41qi036040hnl8a4x0crg7k7wnn7i-pdfarranger-1.12.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9cmn69fr7c216l3jpz4ldzqcaqryfq69-pdfarranger-1.12.1-dist
         /nix/store/jvhkzfd2lzpbaigq5wmx858wdnbvm51y-pdfarranger-1.12.1
error: Cannot build '/nix/store/f7vlcl2c99kvsa4wgxm8v9f1dck33z1d-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3vy44rvnls81ia3f9afy3x5d8snib2xk-system-path
error: Cannot build '/nix/store/pwqbvmb3jlp1sxhfywjfmynwwfp1azbn-nixos-system-tycho-station-25.11.20251007.c9b6fb7.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/85a9rq01h1f69h868726h1m2mrbn622g-nixos-system-tycho-station-25.11.20251007.c9b6fb7
```

### Additional context

Problem seems to be related to `img2pdf` build failure, tagging its maintainers as well.

[pdfarranger.log](https://github.com/user-attachments/files/22761421/pdfarranger.log)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

@veprbl 
@dotlambda 
@symphorien 
@Endle 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449804
