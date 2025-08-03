From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: facetimehd-calibration
Date: Sun, 03 Aug 2025 16:03:47 +0000
Message-ID: <430685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430685
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```
aaron@framework ~/nixpkgs (master)> env NIXPKGS_ALLOW_UNFREE=1 nix-build -A facetimehd-calibration
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
aaron@framework ~/nixpkgs (master)> git rev-parse HEAD
ea3ac4fd69d89a74d5ffd2a3dd78e288582b5003
aaron@framework ~/nixpkgs (master)> env NIXPKGS_ALLOW_UNFREE=1 nix-build -A facetimehd-calibration
these 20 derivations will be built:
  /nix/store/a4drjdsvyg3yicpnbpxw28xkwzjv0ysf-packaging-25.0.tar.gz.drv
  /nix/store/w90awvqbm99vslrlpd2zy8aan1jx0h67-python3.13-bootstrap-flit-core-3.12.0.drv
  /nix/store/kr49fn1nh3k2w5a95gz5qlxxq69xfld3-python3.13-bootstrap-installer-0.7.0.drv
  /nix/store/3w518fldzg0v39vhbbi27ar55mzj3pak-python3.13-bootstrap-packaging-25.0.drv
  /nix/store/7mlj1gcr8kn8943xm9flvnhjz8k7f18r-source.drv
  /nix/store/4y8vvgbgy5wg7003gkr9pr9g94r0ssdm-python3.13-bootstrap-tomli-2.2.1.drv
  /nix/store/igjfz33ny6y9b2iyq58gyysnnxsilf87-python3.13-bootstrap-pyproject-hooks-1.2.0.drv
  /nix/store/jbw2dgd2k0n8hc0ga0w98hny3miiqj0y-python3.13-bootstrap-build-1.2.2.post1.drv
  /nix/store/jf0ysag2m2q6sb79ir7zh2ipdy5c4072-pypa-build-hook.sh.drv
  /nix/store/syj469dh7rvprjq45lywz54ly0qb913w-python3.13-bootstrap-packaging-25.0.drv
  /nix/store/pms3zi5l40gywvxym3miky9k1cnz69jc-python-runtime-deps-check-hook.sh.drv
  /nix/store/zcpa345cvvqpwqlqy4wkaxd0frxd2q4v-pypa-install-hook.drv
  /nix/store/024l8jxqgc6fkk79c8zq0gzw3h7yam5y-python3.13-flit-core-3.12.0.drv
  /nix/store/8qbmh5ddjrjrayyymbyyrz022p0xspiq-python3.13-installer-0.7.0.drv
  /nix/store/551ighvmx9npf5pbww3sbp48ssm4kp58-pypa-install-hook.drv
  /nix/store/42am0wh3cn7jaxkhinlr72834g2ckjx6-python3.13-wheel-0.46.1.drv
  /nix/store/lcglqmgv3py5syqs3igcmqcm3pm9d7kb-setuptools-build-hook.drv
  /nix/store/71vy6y81kyhy1pmyf2ahjhzh65c53y9r-unrar-wrapper-1.0.0.drv
  /nix/store/dq5yd4b13n17pyvhjnml46j1q296pndf-bootcamp5.1.5769.zip.drv
  /nix/store/1zs42dy9r0q83d2qylajhh86bd5b6r97-facetimehd-calibration-5.1.5769.drv
building '/nix/store/dq5yd4b13n17pyvhjnml46j1q296pndf-bootcamp5.1.5769.zip.drv'...
building '/nix/store/w90awvqbm99vslrlpd2zy8aan1jx0h67-python3.13-bootstrap-flit-core-3.12.0.drv' on 'ssh://arche.node'...
building '/nix/store/a4drjdsvyg3yicpnbpxw28xkwzjv0ysf-packaging-25.0.tar.gz.drv'...
building '/nix/store/7mlj1gcr8kn8943xm9flvnhjz8k7f18r-source.drv'...

trying https://download.info.apple.com/Mac_OS_X/031-30890-20150812-ea191174-4130-11e5-a125-930911ba098f/bootcamp5.1.5769.zip
curl: --continue-at is mutually exclusive with --range
curl: option -r: is badly used here
curl: try 'curl --help' for more information
error checking the existence of https://tarballs.nixos.org/sha256/1dzyv457fp6d8ly29sivqn6llwj5ydygx7p8kzvdnsp11zvid2xi:
curl: --continue-at is mutually exclusive with --range
curl: option -r: is badly used here
curl: try 'curl --help' for more information
error: cannot download bootcamp5.1.5769.zip from any mirror
error: builder for '/nix/store/dq5yd4b13n17pyvhjnml46j1q296pndf-bootcamp5.1.5769.zip.drv' failed with exit code 1;
       last 10 log lines:
       >
       > trying https://download.info.apple.com/Mac_OS_X/031-30890-20150812-ea191174-4130-11e5-a125-930911ba098f/bootcamp5.1.5769.zip
       > curl: --continue-at is mutually exclusive with --range
       > curl: option -r: is badly used here
       > curl: try 'curl --help' for more information
       > error checking the existence of https://tarballs.nixos.org/sha256/1dzyv457fp6d8ly29sivqn6llwj5ydygx7p8kzvdnsp11zvid2xi:
       > curl: --continue-at is mutually exclusive with --range
       > curl: option -r: is badly used here
       > curl: try 'curl --help' for more information
       > error: cannot download bootcamp5.1.5769.zip from any mirror
       For full logs, run:
         nix log /nix/store/dq5yd4b13n17pyvhjnml46j1q296pndf-bootcamp5.1.5769.zip.drv
error: 1 dependencies of derivation '/nix/store/1zs42dy9r0q83d2qylajhh86bd5b6r97-facetimehd-calibration-5.1.5769.drv' failed to build
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.40, finix, 25.05, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/home/aaron/nixpkgs`
```

### Notify maintainers

i don't know @philiptaron but from what i seen i think he is a person who knows about this sort of thing... 🤔
apologies if i'm way off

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
GitHub: https://github.com/NixOS/nixpkgs/issues/430685
