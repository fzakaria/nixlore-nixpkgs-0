From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: onetbb
Date: Fri, 31 Oct 2025 12:28:49 +0000
Message-ID: <457225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457225
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

try to build davinci-resolve on github actions


### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
96% tests passed, 5 tests failed out of 138

Total Test time (real) = 162.25 sec

The following tests FAILED:
          5 - test_collaborative_call_once (Subprocess aborted)
         25 - test_task_arena (Subprocess aborted)
         54 - test_overwrite_node (Subprocess aborted)
         55 - test_write_once_node (Subprocess aborted)
        126 - test_malloc_pools (Subprocess aborted)
```



```

         nix log /nix/store/cyw2n76nibvnd9wr7k85ryg8qrr7yd1j-onetbb-2022.2.0.drv
error: Cannot build '/nix/store/ib67f0q2cvx26iivdzlkx0g4ax0l0haa-appimage-run-usr-multi.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8j0l08jqm3v51xcar5q4zv3lccji8pwv-appimage-run-usr-multi
error: Cannot build '/nix/store/p57ygpbhlc7rmwxfjy98mdm02jbfmvmp-appimage-run-fhs.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7wy03nh210yizlidivy1yq6rp1v1gn90-appimage-run-fhs
error: Cannot build '/nix/store/1fdbq84p0hknab8n12lp7l3wrbr0ihx7-appimage-run-init.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bbv1fawnrxpnhdml5bgjmn49c1k95cgs-appimage-run-init
error: Cannot build '/nix/store/j854sa3gksvwsnhimh0cdyp4w3jbnlxx-appimage-run.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/22lmm5y023jirs453fz5vv2p33zbvd8g-appimage-run
error: Cannot build '/nix/store/chf7vyjh7qv2h935crhw5rykjsyz418p-davinci-resolve-20.2.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/53a7yhknd0y6xdqmzspmsn66xlskh6bq-davinci-resolve-20.2.2
error: Cannot build '/nix/store/0n431xr86zlry20s37bhnlpi0p7vss67-davinci-resolve-20.2.2-fhsenv-rootfs.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ydvhsq923vmzaa126k63dgxsca7y8nvf-davinci-resolve-20.2.2-fhsenv-rootfs
error: Cannot build '/nix/store/hgx0w60wz5l0qx846jk07kgjsb1q9388-davinci-wrapper.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0p30d7fqc1ra4vnwhxzfr858b54li9a7-davinci-wrapper
error: Cannot build '/nix/store/rl6km9paa5krriw60idsbgri1x4a1vkr-davinci-resolve-20.2.2-init.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/si94vwgqw5a6f46p62a3cz9dn0bir5yv-davinci-resolve-20.2.2-init
error: Cannot build '/nix/store/3xq58gkhw0pz9smrin7vi2qbhr2fadfs-davinci-resolve-20.2.2-bwrap.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/v3s6pjgypjwxgnpfraxpgifngzdm71v1-davinci-resolve-20.2.2-bwrap
error: Cannot build '/nix/store/p0rn9q87nbvznl51ccq074wkjg1r19rf-davinci-resolve-20.2.2.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/py9n5nbwmsf60kcd2r4h86f21kcx035m-davinci-resolve-20.2.2
```

### Additional context

https://github.com/mio-19/cache/actions/runs/18968848154/job/54171529633
github workflow https://github.com/mio-19/cache/blob/300ef72b7b47ac740d099db7909d0fabb4e68f0f/.github/workflows/build.yml

### System metadata

TODO

### Notify maintainers

@silvanshade  @thoughtpolice @hesiod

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
GitHub: https://github.com/NixOS/nixpkgs/issues/457225
