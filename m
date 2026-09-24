From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package source-meta-json-schema fails to compile
Date: Thu, 24 Sep 2026 18:11:44 +0000
Message-ID: <566593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566593
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

```
[ 20%] Building CryptoKit Swift shim (arm64)
error: tool 'swiftc' not found
make[2]: *** [vendor/core/src/core/crypto/CMakeFiles/sourcemeta_core_crypto.dir/build.make:74: vendor/core/src/core/crypto/crypto_eddsa_cryptokit_arm64.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1771: vendor/core/src/core/crypto/CMakeFiles/sourcemeta_core_crypto.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 20%] Building C object vendor/core/CMakeFiles/pcre2.dir/vendor/pcre2/src/pcre2_compile_cgroup.c.o
[ 20%] Building C object vendor/core/CMakeFiles/cmark_gfm.dir/vendor/cmark-gfm/extensions/tagfilter.c.o
[ 20%] Building C object vendor/core/CMakeFiles/pcre2.dir/vendor/pcre2/src/pcre2_compile_class.c.o
[ 20%] Building C object vendor/core/CMakeFiles/cmark_gfm.dir/vendor/cmark-gfm/extensions/tasklist.c.o
[ 21%] Linking C static library libcmark_gfm.a
[ 21%] Building C object vendor/core/CMakeFiles/pcre2.dir/vendor/pcre2/src/pcre2_config.c.o
[ 23%] Building CXX object vendor/core/src/core/time/CMakeFiles/sourcemeta_core_time.dir/rfc850_date.cc.o
[ 23%] Building C object vendor/core/CMakeFiles/pcre2.dir/vendor/pcre2/src/pcre2_context.c.o
[ 23%] Built target cmark_gfm
```

looks like the build depends on `swiftc`

### Steps to reproduce

add source-meta-json-schema package

### Expected behaviour

build/install

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.0.0, macOS 27.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.35.1`
 - nixpkgs: `/nix/store/9kj7xplg18izvf8mx4s7q5kzqpw6pcw4-source`



### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@amerinor01 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

_No response_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/566593
