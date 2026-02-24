From: "robbiesumner" <robbiesumner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.jupytext
Date: Tue, 24 Feb 2026 10:06:31 +0000
Message-ID: <493614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493614
X-GitHub-Login: robbiesumner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

- Build the package on nixpkgs-unstable

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322416043

### Relevant log output

```console
error: Cannot build '/nix/store/a0r71hhq6mz38605rm4l0fql2alaxbvy-python3.13-jupytext-1.18.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/35jgbdcxnp921bm4bglabn8wlw9f5hql-python3.13-jupytext-1.18.1
         /nix/store/v6m3vxqqa4kkq502mkxs7xxmx8s7974i-python3.13-jupytext-1.18.1-dist
       Last 25 log lines:
       >         ],
       >     )
       >     def test_async_and_sync_files_are_in_sync(async_file, sync_file):
       >         async_code = Path(async_file).read_text()
       >         sync_code = generate_sync_code_from_async_code(async_code)
       >     
       >         actual_sync_code = Path(sync_file).read_text()
       >         try:
       > >           assert actual_sync_code == sync_code
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.10, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`

### Notify maintainers

@GaetanLepage 
@natsukium 
@thomasjm 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493614
