From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: terragrunt
Date: Sat, 20 Dec 2025 12:57:20 +0000
Message-ID: <472704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472704
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Build `terragrunt`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/316903994

### Relevant log output

```console
go: inconsistent vendoring in /build/source:
        cloud.google.com/go/storage@v1.58.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        dario.cat/mergo@v1.0.2: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/NYTimes/gziphandler@v1.1.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/ProtonMail/go-crypto@v1.3.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
...
        github.com/tencentcloud/tencentcloud-sdk-go@v3.0.82+incompatible: is replaced in go.mod, but not marked as replaced in vendor/modules.txt
        github.com/terraform-linters/tflint: is replaced in go.mod, but not marked as replaced in vendor/modules.txt

        To ignore the vendor directory, use -mod=readonly or -mod=mod.
        To sync the vendor directory, run:
                go mod vendor
make: *** [Makefile:48: generate-mocks] Error 1
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.62, NixOS, 25.11 (Xantusia), 25.11.20251215.c8cfcd6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/1pga6kbxmh6i8pylg4w7k88xksx3lwvx-source`

### Notify maintainers

cc @06kellyjac @qjoly @kashw2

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
GitHub: https://github.com/NixOS/nixpkgs/issues/472704
