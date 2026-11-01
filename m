From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openssl
Date: Sun, 01 Nov 2026 04:32:17 +0000
Message-ID: <581645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581645
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix build --no-link no-substitute github:nixos/nixpkgs#openssl

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
30-test_afalg.t ......................... 
# The results of this test will end up in test-runs/test_afalg
1..1
    # Subtest: ../../test/afalgtest
    1..2
        # Subtest: test_afalg_aes_cbc
        1..3
ALG_PERR: engines/e_afalg.c(462): Failed to bind socket : No such file or directory
        # ERROR: (bool) 'EVP_CipherInit_ex(ctx, cipher, e, key, iv, 1) == true' failed @ test/afalgtest.c:79
        # false
        # 80B3FAF7FF7F0000:error:40000067:lib(128)::socket bind failed:engines/e_afalg.c:463:
        # OPENSSL_TEST_RAND_SEED=1793507096
        not ok 1 - iteration 1
ALG_PERR: engines/e_afalg.c(462): Failed to bind socket : No such file or directory
        # ERROR: (bool) 'EVP_CipherInit_ex(ctx, cipher, e, key, iv, 1) == true' failed @ test/afalgtest.c:79
        # false
        # 80B3FAF7FF7F0000:error:40000067:lib(128)::socket bind failed:engines/e_afalg.c:463:
        # OPENSSL_TEST_RAND_SEED=1793507096
        not ok 2 - iteration 2
ALG_PERR: engines/e_afalg.c(462): Failed to bind socket : No such file or directory
        # ERROR: (bool) 'EVP_CipherInit_ex(ctx, cipher, e, key, iv, 1) == true' failed @ test/afalgtest.c:79
        # false
        # 80B3FAF7FF7F0000:error:40000067:lib(128)::socket bind failed:engines/e_afalg.c:463:
        # OPENSSL_TEST_RAND_SEED=1793507096
        not ok 3 - iteration 3
    # OPENSSL_TEST_RAND_SEED=1793507096
    not ok 1 - test_afalg_aes_cbc
    ok 2 - test_pr16743
../../util/wrap.pl ../../test/afalgtest => 1
not ok 1 - running afalgtest

#   Failed test 'running afalgtest'
#   at test/recipes/30-test_afalg.t line 21.
```

### Additional context

[openssl-3.5.9.drv.log](https://github.com/user-attachments/files/34231436/openssl-3.5.9.drv.log)

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.05 (Yarara), 26.05.20261029.6f06d20`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/ydk30pf7qngrw0ws113m9p005p681rxy-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581645
