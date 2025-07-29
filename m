From: "soebbing" <soebbing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: superfile
Date: Tue, 29 Jul 2025 11:57:41 +0000
Message-ID: <429331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429331
X-GitHub-Login: soebbing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Run `nix shell 'github:nixos/nixpkgs/nixos-unstable#superfile'` (on a Darwin machine)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/303717547

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/ivpj11cxfwgzybcfrrc9xsbksl8v62c8-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage .
Building subPackage ./src/cmd
Building subPackage ./src/config
Building subPackage ./src/config/icon
Building subPackage ./src/internal
Building subPackage ./src/internal/common
Building subPackage ./src/internal/ui
Building subPackage ./src/internal/ui/prompt
Building subPackage ./src/internal/ui/rendering
Building subPackage ./src/internal/ui/sidebar
Building subPackage ./src/internal/utils
Building subPackage ./src/pkg/file_preview
Building subPackage ./src/pkg/string_function
Running phase: checkPhase
--- FAIL: TestCompressSelectedFiles (5.09s)
    --- FAIL: TestCompressSelectedFiles/Single_File_Compress (1.01s)
        handle_file_operation_test.go:143: 
                Error Trace:    /private/tmp/nix-build-superfile-1.3.2.drv-0/source/src/internal/handle_file_operation_test.go:143
                Error:          Condition never satisfied
                Test:           TestCompressSelectedFiles/Single_File_Compress
                Messages:       Extraction of files failed Required - [/private/tmp/nix-build-superfile-1.3.2.drv-0/TestCompressSelectedFiles1175718620/001/file1]+[file1.txt]
    --- FAIL: TestCompressSelectedFiles/Single_Directory_Compress (1.02s)
        handle_file_operation_test.go:143: 
                Error Trace:    /private/tmp/nix-build-superfile-1.3.2.drv-0/source/src/internal/handle_file_operation_test.go:143
                Error:          Condition never satisfied
                Test:           TestCompressSelectedFiles/Single_Directory_Compress
                Messages:       Extraction of files failed Required - [/private/tmp/nix-build-superfile-1.3.2.drv-0/TestCompressSelectedFiles1175718620/001/dir1(1)]+[dir1/file2.txt]
    --- FAIL: TestCompressSelectedFiles/Single_File_Compress_with_select_mode_without_selection (1.02s)
        handle_file_operation_test.go:143: 
                Error Trace:    /private/tmp/nix-build-superfile-1.3.2.drv-0/source/src/internal/handle_file_operation_test.go:143
                Error:          Condition never satisfied
                Test:           TestCompressSelectedFiles/Single_File_Compress_with_select_mode_without_selection
                Messages:       Extraction of files failed Required - [/private/tmp/nix-build-superfile-1.3.2.drv-0/TestCompressSelectedFiles1175718620/001/file1]+[file1.txt]
    --- FAIL: TestCompressSelectedFiles/Single_File_Compress_with_select_mode_with_different_cursor_and_selection (1.02s)
        handle_file_operation_test.go:143: 
                Error Trace:    /private/tmp/nix-build-superfile-1.3.2.drv-0/source/src/internal/handle_file_operation_test.go:143
                Error:          Condition never satisfied
                Test:           TestCompressSelectedFiles/Single_File_Compress_with_select_mode_with_different_cursor_and_selection
                Messages:       Extraction of files failed Required - [/private/tmp/nix-build-superfile-1.3.2.drv-0/TestCompressSelectedFiles1175718620/001/file1]+[file1.txt]
    --- FAIL: TestCompressSelectedFiles/Multi_file_compression (1.01s)
        handle_file_operation_test.go:143: 
                Error Trace:    /private/tmp/nix-build-superfile-1.3.2.drv-0/source/src/internal/handle_file_operation_test.go:143
                Error:          Condition never satisfied
                Test:           TestCompressSelectedFiles/Multi_file_compression
                Messages:       Extraction of files failed Required - [/private/tmp/nix-build-superfile-1.3.2.drv-0/TestCompressSelectedFiles1175718620/001/dir2(1)]+[dir2 dir1/file2.txt file1.txt]
FAIL
FAIL    github.com/yorukot/superfile/src/internal       5.909s
FAIL
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/fy1zkcaf993w05ylfqx93b27am49i27b-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429331
