From: "kryzar" <kryzar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sage
Date: Mon, 13 Jul 2026 11:46:45 +0000
Message-ID: <541414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541414
X-GitHub-Login: kryzar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Build the `sage` package.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/336841351

### Relevant log output

```console
sage-tests> ../nix/store/gng8k9y6qln885m5idqmdy8wx0i2vx8j-sage-src-10.9/src/sage/numerical/backends/ppl_backend_test.py . [ 84%]
sage-tests> .                                                                        [ 85%]
sage-tests> ../nix/store/gng8k9y6qln885m5idqmdy8wx0i2vx8j-sage-src-10.9/src/sage/rings/function_field/function_field_test.py . [ 86%]
sage-tests> .......                                                                  [ 93%]
sage-tests> ../nix/store/gng8k9y6qln885m5idqmdy8wx0i2vx8j-sage-src-10.9/src/sage/rings/padics/padic_lattice_element_test.py . [ 94%]
sage-tests> ...                                                                      [ 97%]
sage-tests> ../nix/store/gng8k9y6qln885m5idqmdy8wx0i2vx8j-sage-src-10.9/src/sage/rings/valuation/mapped_valuation_test.py . [ 98%]
sage-tests> .                                                                        [100%]/nix/store/16b7qk569x4v836n226vl7kyxlq4ly9f-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/store/gng8k9y6qln885m5idqmdy8wx0i2vx8j-sage-src-10.9/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: '/nix/store/gng8k9y6qln885m5idqmdy8wx0i2vx8j-sage-src-10.9/pytest-cache-files-037e0emw'
sage-tests>   config.cache.set("cache/nodeids", sorted(self.cached_nodeids))
sage-tests> 
sage-tests> 
sage-tests> ================== 94 passed, 2 skipped in 577.76s (0:09:37) ===================
error: Cannot build '/nix/store/ylkkcyi6x9lwx7xg241qq1bx41x5y259-sage-tests-10.9.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/l0svc8pwafz5shp0zpcmgpsxsxy8ffgj-sage-tests-10.9
       Last 25 log lines:
       > ...                                                                      [ 36%]
       > ../nix/store/gng8k9y6qln885m5idqmdy8wx0i2vx8j-sage-src-10.9/src/sage/manifolds/differentiable/symplectic_form_test.py . [ 37%]
       > ..................................                                       [ 73%]
       > ../nix/store/gng8k9y6qln885m5idqmdy8wx0i2vx8j-sage-src-10.9/src/sage/manifolds/differentiable/tensorfield_paral_test.py . [ 74%]
       >                                                                          [ 74%]
       > ../nix/store/gng8k9y6qln885m5idqmdy8wx0i2vx8j-sage-src-10.9/src/sage/numerical/backends/cvxopt_backend_test.py . [ 75%]
       > .                                                                        [ 76%]
       > ../nix/store/gng8k9y6qln885m5idqmdy8wx0i2vx8j-sage-src-10.9/src/sage/numerical/backends/glpk_backend_test.py . [ 77%]
       > .                                                                        [ 78%]
       > ../nix/store/gng8k9y6qln885m5idqmdy8wx0i2vx8j-sage-src-10.9/src/sage/numerical/backends/glpk_exact_backend_test.py . [ 79%]
       > .                                                                        [ 80%]
       > ../nix/store/gng8k9y6qln885m5idqmdy8wx0i2vx8j-sage-src-10.9/src/sage/numerical/backends/interactivelp_backend_test.py . [ 81%]
       > .                                                                        [ 82%]
       > ../nix/store/gng8k9y6qln885m5idqmdy8wx0i2vx8j-sage-src-10.9/src/sage/numerical/backends/ppl_backend_test.py . [ 84%]
       > .                                                                        [ 85%]
       > ../nix/store/gng8k9y6qln885m5idqmdy8wx0i2vx8j-sage-src-10.9/src/sage/rings/function_field/function_field_test.py . [ 86%]
       > .......                                                                  [ 93%]
       > ../nix/store/gng8k9y6qln885m5idqmdy8wx0i2vx8j-sage-src-10.9/src/sage/rings/padics/padic_lattice_element_test.py . [ 94%]
       > ...                                                                      [ 97%]
       > ../nix/store/gng8k9y6qln885m5idqmdy8wx0i2vx8j-sage-src-10.9/src/sage/rings/valuation/mapped_valuation_test.py . [ 98%]
       > .                                                                        [100%]/nix/store/16b7qk569x4v836n226vl7kyxlq4ly9f-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/store/gng8k9y6qln885m5idqmdy8wx0i2vx8j-sage-src-10.9/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: '/nix/store/gng8k9y6qln885m5idqmdy8wx0i2vx8j-sage-src-10.9/pytest-cache-files-037e0emw'
       >   config.cache.set("cache/nodeids", sorted(self.cached_nodeids))
       >
       >
       > ================== 94 passed, 2 skipped in 577.76s (0:09:37) ===================
       For full logs, run:
         nix log /nix/store/ylkkcyi6x9lwx7xg241qq1bx41x5y259-sage-tests-10.9.drv
error: Cannot build '/nix/store/y79ifsq976m60k08mifvvj5xkifqnas6-sage-10.9.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hkmrav40kb98v1fqmraqj00fy000h0sa-sage-10.9
error: Build failed due to failed dependency
error: Cannot build '/nix/store/fjrndm3pj59r2hk28hhj4831q9jqgnp6-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8h6jnavg4pqhi9xrl4aciz92mhy9mr04-home-manager-path
error: Build failed due to failed dependency
error: Cannot build '/nix/store/ldzjlj83ylilglkwkgxjcdjvv495842d-activation-script.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qmffgykcah07mkagcxsa0d179rp7952g-activation-script
error: Cannot build '/nix/store/45wday5v1pvp2rrkk1ckwcy1cvimlfs5-hm_hmfontconfigfonts.xml.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/i2amld1f7x79fh8n8pdbjlrminmax4sz-hm_hmfontconfigfonts.xml
error: Cannot build '/nix/store/l55qzrrls5qqjpymqjdmy2pf230mfhgd-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zbbxkdkmf4f758wzhzyjsgr2svvqbldq-home-manager-generation
error: Build failed due to failed dependency
```

### Additional context

`sage-tests` fails as part of `sage` building.

### System metadata


 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260711.e7a3ca8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/xqn9dl7vvji4mmp8h57xc39p2dp752vx-source`

### Notify maintainers

@timokau @7c6f434c @collares

Thank you!

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/541414
