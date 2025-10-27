From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sagedoc
Date: Mon, 27 Oct 2025 15:00:25 +0000
Message-ID: <456220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456220
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build `sageWithDoc` with unstable (6a08e6bb4e46ff7fcbb53d409b253f6bad8a28ce)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310484790

### Relevant log output

```console
┃ error: Cannot build '/nix/store/qbmi619vmpgk42wpq8c7pr7w3dzhd3kh-nixos-system-bestosprec-25.11.20251025.6a08e6b.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/d7dsxcamvdlsh0lbw6c6d0q6xlf3dhgb-nixos-system-bestosprec-25.11.20251025.6a08e6b
┃ error: Cannot build '/nix/store/fabnnvgxsy4dmf9k5n2i0cv4xjmk1gbw-system-path.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/i7ymswv6hvp357zzahaqin3g86gcmag7-system-path
┃ error: Cannot build '/nix/store/2v1fmp9zr485ay25pbsajdhvn3fa0qcv-sagedoc-10.7.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/9lacb5771xqaaqix8bkknccgh7bzcwsy-sagedoc-10.7
┃ error: Cannot build '/nix/store/zdl7q6swkczyg0ik7jfhvpxbd0v0phny-sage-with-env-10.7.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/0bs5ccpfdyadclrkw2kkdkmiiz3yx2n3-sage-with-env-10.7
┃ error: Cannot build '/nix/store/4zff8lzn2qvnblk9jz0k3j91zvdfrixn-python3.13-pplpy-0.8.10.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/9qgzhqxr1zm2yj3f62zg3mp6fb45fjrc-python3.13-pplpy-0.8.10-dist
┃          /nix/store/dd44snrjmav3qg95273w3zjp0pvbb3kk-python3.13-pplpy-0.8.10-doc
┃          /nix/store/jysshlxnsy6w52282dnw3sqdc446y74x-python3.13-pplpy-0.8.10
┃ error: Cannot build '/nix/store/z72vrm7l7gnlq4vza3rin36ixq71s13y-python3-3.13.8-env.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/kc6nm9c176hsw4gvn8ip2kr5n1my7cnl-python3-3.13.8-env
┃ error: Cannot build '/nix/store/0d7d3s159xga9jl3pm3a602kxw4v8rfr-python3.13-gmpy2-2.2.1.drv'.
┃        Reason: builder failed with exit code 1.
┃        Output paths:
┃          /nix/store/6whqrhy1k7ddhcml4b5xr2yxkqkc4zmn-python3.13-gmpy2-2.2.1
┃          /nix/store/inba4r7zr3afgrz0dn2xdmkb51s39cwn-python3.13-gmpy2-2.2.1-dist
```

### Additional context

_No response_

### System metadata

Using flake to build from 6a08e6bb4e46ff7fcbb53d409b253f6bad8a28ce

### Notify maintainers


      @timokau
      @raskin
      @collares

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
GitHub: https://github.com/NixOS/nixpkgs/issues/456220
