From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dotnetCorePackages.dotnet_10.vmr
Date: Thu, 07 Aug 2025 18:01:52 +0000
Message-ID: <431811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431811
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forked from https://github.com/NixOS/nixpkgs/issues/430989#issuecomment-3157180482

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

build dotnetCorePackages.dotnet_10.vmr on x86_64-linux

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/37v3zh25741cqykcg4npnsb4y31i5phg-dotnet-vmr-10.0.0-preview.6.drv' failed with exit code 139;
       last 25 log lines:
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Updating Autotools / GNU config script to a newer upstream version: ./src/runtime/src/native/external/zlib-ng/tools/config.sub
       > Running phase: configurePhase
       >
       > Welcome to .NET 10.0!
       > ---------------------
       > SDK Version: 10.0.100-preview.6.25358.103
       >
       > ----------------
       > Installed an ASP.NET Core HTTPS development certificate.
       > To trust the certificate, run 'dotnet dev-certs https --trust'
       > Learn about HTTPS: https://aka.ms/dotnet-https
       >
       > ----------------
       > Write your first app: https://aka.ms/dotnet-hello-world
       > Find out what's new: https://aka.ms/dotnet-whats-new
       > Explore documentation: https://aka.ms/dotnet-docs
       > Report issues and find source on GitHub: https://github.com/dotnet/core
       > Use 'dotnet --help' to see available commands or visit: https://aka.ms/dotnet-cli
       > --------------------------------------------------------------------------------------
       > Package source with Name: Package source 1 added successfully.
       > Package source with Name: Package source 2 added successfully.
       >   ./.dotnet SDK directory exists...it will not be installed
       >
       > ./prep-source-build.sh: line 291:  6140 Segmentation fault         (core dumped) "$dotnetSdk/dotnet" build "$REPO_ROOT/eng/init-detect-binaries.proj" "/p:BinariesMode=Clean" "/p:AllowedBinariesFile=$REPO_ROOT/eng/allowed-sb-binaries.txt" "/p:BinariesPackagesDir=$packagesDir" "/bl:artifacts/log/prep-remove-binaries.binlog" "/fileLoggerParameters:LogFile=artifacts/log/prep-remove-binaries.log" "${positional_args[@]}"
       For full logs, run 'nix log /nix/store/37v3zh25741cqykcg4npnsb4y31i5phg-dotnet-vmr-10.0.0-preview.6.drv'.
error: 1 dependencies of derivation '/nix/store/kcgz90gj2apq2axk4l38bligg8k1g1p6-dotnet-sdk-10.0.100-preview.6.25358.103.drv' failed to build
error: 1 dependencies of derivation '/nix/store/an8kxgyi8wjnd2mg7fhjzdcfsi27r3mq-dotnet-sdk-wrapped-10.0.100-preview.6.25358.103.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3hr2sj9qcvg8v4fkyik9jx5gsh5mcz60-nix-shell-env.drv' failed to build
```

### Additional context

_No response_

### System metadata

@michaelhthomas can you provide this? (`nix-shell -p nix-info --run "nix-info -m"`)

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/431811
