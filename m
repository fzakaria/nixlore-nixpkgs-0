From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: postgresql_18
Date: Mon, 06 Oct 2025 21:26:24 +0000
Message-ID: <449263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449263
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

25.11 staging

### Steps to reproduce

```
root@9e78bc99163f /xx (git)-[xx] # /nix/store/injkr1nci8cw2x5a8c4smdjg555imyb7-nix-2.29.1/bin/nix build ".#nixpkgs.postgresql_18"
error: Cannot build '/nix/store/x7a6aycpvlhr275jh61x73lhd4bfrj3r-postgresql-18.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/1dndzxs4srqb7i76hrn7kf9b4ylir7iq-postgresql-18.0-debug
         /nix/store/1rcpwbz1spiq8v2ffq9bspva8r3f9nld-postgresql-18.0-man
         /nix/store/4wj8km41712i0nbb1ir1bqcs8yq7gjg0-postgresql-18.0-doc
         /nix/store/6x1kk4brr7i2nf6wppai7l60kh5yyzz4-postgresql-18.0-jit
         /nix/store/8cgdavr1xha63chs8wjwcm1f2k25kzmh-postgresql-18.0-pltcl
         /nix/store/b0vmxvyy9ckmsi4n6w2ff5a2gqr6cb1y-postgresql-18.0-plpython3
         /nix/store/b832qh1blcr1svdm6hnma351ybcp7j6v-postgresql-18.0-plperl
         /nix/store/kjwf3xf3bawdq7d8zml0dnfgvhiryjbs-postgresql-18.0
         /nix/store/mryipb375p787ll1f203fqp0d1d93j3q-postgresql-18.0-lib
         /nix/store/wcx6b0d0ma5k5vm39nsfrxp21gjv5xs7-postgresql-18.0-dev
       Last 25 log lines:
       > ok 98        - vacuum-skip-locked                         71 ms
       > ok 99        - stats                                     290 ms
       > ok 100       - horizons                                   29 ms
       > ok 101       - predicate-hash                            104 ms
       > ok 102       - predicate-gist                            216 ms
       > ok 103       - predicate-gin                             472 ms
       > ok 104       - partition-concurrent-attach                81 ms
       > ok 105       - partition-drop-index-locking              105 ms
       > ok 106       - partition-key-update-1                    301 ms
       > ok 107       - partition-key-update-2                     91 ms
       > ok 108       - partition-key-update-3                    283 ms
       > ok 109       - partition-key-update-4                    114 ms
       > ok 110       - plpgsql-toast                             176 ms
       > ok 111       - cluster-conflict                           49 ms
       > ok 112       - cluster-conflict-partition                 55 ms
       > ok 113       - truncate-conflict                          62 ms
       > ok 114       - serializable-parallel                      38 ms
       > ok 115       - serializable-parallel-2                    37 ms
       > ok 116       - serializable-parallel-3                    65 ms
       > ok 117       - matview-write-skew                        114 ms
       > ok 118       - lock-nowait                                47 ms
       > 1..118
       > # All 118 tests passed.
       > make[2]: Leaving directory '/tmp/nix-build-postgresql-18.0.drv-0/source/src/test/isolation'
       > make[1]: Leaving directory '/tmp/nix-build-postgresql-18.0.drv-0/source/src/test'
       For full logs, run:
         nix log /nix/store/x7a6aycpvlhr275jh61x73lhd4bfrj3r-postgresql-18.0.drv
/nix/store/injkr1nci8cw2x5a8c4smdjg555imyb7-nix-2.29.1/bin/nix build   1199.04s user 156.08s system 307% cpu 7:20.58 total
```

was build against nixpkgs f2ebc99bb035b412d78d5c8537e5a471c7f6c6bc. which should include https://github.com/NixOS/nixpkgs/pull/448817

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
https://gist.github.com/h0nIg/15c8a70dff90b21ee2fff485bf12212f
```

### Additional context

_No response_

### System metadata

x64

### Notify maintainers

@NixOS/postgres 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449263
