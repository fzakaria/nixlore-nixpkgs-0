From: "mkannwischer" <mkannwischer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: scipopt-zimpl
Date: Mon, 08 Dec 2025 08:49:14 +0000
Message-ID: <468912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468912
X-GitHub-Login: mkannwischer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

```
nix build 'github:NixOS/nixpkgs/d9bc5c7dceb30d8d6fafa10aeb6aa8a48c218454#or-tools' --system aarch64-darwin
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/314535361

### Relevant log output

```console
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
/private/tmp/nix-build-scipopt-zimpl-362.drv-0/source/check /private/tmp/nix-build-scipopt-zimpl-362.drv-0/source/build
Test expr (lp) OK
Test expr (tbl) OK
Test param (lp) OK
Test param (tbl) OK
Test set (lp) OK
Test set (tbl) OK
Test subto (lp) OK
Test subto (tbl) OK
Test condit (lp) OK
Test condit (tbl) OK
Test var (lp) OK
Test var (tbl) OK
Test bool (lp) OK
Test bool (tbl) OK
Test define (lp) OK
Test define (tbl) OK
Test vinst (lp) OK
Test vinst (tbl) OK
Test sos (lp) OK
Test sos (tbl) OK
Test read (lp) OK
Test read (tbl) OK
Test presol (mps) OK
Test presol (tbl) OK
Test presol (mst) OK
Test presol (ord) OK
Test presol.zpl (hum) OK
Test print.zpl (out) OK
Test minlp.zpl (pip) OK
Test metaio (lp) FAIL
Test metaio (out) OK
Test qubo.zpl (qbo: lp) OK
Test qubo.zpl (qbo: q) OK
Test qubo.zpl (qbo: q0cp) OK
Test qubo (tbl) OK
Test bqp50-1 (qbo2) OK
Test ps5-1 (qbo2) OK
Test bqp50-1 (qbo3) OK
Test ps5-1 (qbo3) OK
Test w139.zpl (warn) OK
Test w140.zpl (warn) OK
Test w162.zpl (warn) OK
Test w164_1.zpl (warn) OK
Test w164_2.zpl (warn) OK
Test w165.zpl (warn) OK
Test w166.zpl (warn) OK
Test w186_1.zpl (warn) OK
Test w186_2.zpl (warn) OK
Test w187.zpl (warn) OK
Test w187_1.zpl (warn) OK
Test w187_2.zpl (warn) OK
Test w195.zpl (warn) OK
Test w200.zpl (warn) OK
Test w202_1.zpl (warn) OK
Test w202_2.zpl (warn) OK
Test w203_1.zpl (warn) OK
Test w205.zpl (warn) OK
Test w206.zpl (warn) OK
Test w213.zpl (warn) OK
Test w215.zpl (warn) OK
Test w223.zpl (warn) OK
Test w301.zpl (warn) OK
Test w302.zpl (warn) OK
Test w600.zpl (warn) OK
Test w601.zpl (warn) OK
Test w602.zpl (warn) OK
Test w603.zpl (warn) OK
Test w215 -1 (warn) OK
Test w215 -2 (warn) OK
Test e105.zpl (err) OK
Test e105_1.zpl (err) OK
Test e105_2.zpl (err) OK
Test e106.zpl (err) OK
Test e107.zpl (err) OK
Test e108.zpl (err) OK
Test e109.zpl (err) OK
Test e110_1.zpl (err) OK
Test e110_2.zpl (err) OK
Test e111.zpl (err) OK
Test e112.zpl (err) OK
Test e113.zpl (err) OK
Test e114.zpl (err) OK
Test e115.zpl (err) OK
Test e116.zpl (err) OK
Test e117.zpl (err) OK
Test e118_1.zpl (err) OK
Test e118_2.zpl (err) OK
Test e118_3.zpl (err) OK
Test e119_1.zpl (err) OK
Test e119_2.zpl (err) OK
Test e119_3.zpl (err) OK
Test e119_4.zpl (err) OK
Test e120_1.zpl (err) OK
Test e120_2.zpl (err) OK
Test e120_3.zpl (err) OK
Test e120_4.zpl (err) OK
Test e121.zpl (err) OK
Test e123.zpl (err) OK
Test e124.zpl (err) OK
Test e125.zpl (err) OK
Test e126_1.zpl (err) OK
Test e126_2.zpl (err) OK
Test e127.zpl (err) OK
Test e128.zpl (err) OK
Test e129.zpl (err) OK
Test e131.zpl (err) OK
Test e132.zpl (err) OK
Test e133_1.zpl (err) OK
Test e133_10.zpl (err) OK
Test e133_2.zpl (err) OK
Test e133_3.zpl (err) OK
Test e133_4.zpl (err) OK
Test e133_5.zpl (err) OK
Test e133_6.zpl (err) OK
Test e133_7.zpl (err) OK
Test e133_8.zpl (err) OK
Test e133_9.zpl (err) OK
Test e134.zpl (err) OK
Test e135_1.zpl (err) OK
Test e135_2.zpl (err) OK
Test e135_3.zpl (err) OK
Test e141.zpl (err) OK
Test e142_1.zpl (err) OK
Test e142_2.zpl (err) OK
Test e143.zpl (err) OK
Test e144.zpl (err) OK
Test e145.zpl (err) OK
Test e146.zpl (err) OK
Test e147.zpl (err) OK
Test e148.zpl (err) OK
Test e149.zpl (err) OK
Test e150.zpl (err) OK
Test e151_1.zpl (err) OK
Test e151_2.zpl (err) OK
Test e151_3.zpl (err) OK
Test e151_4.zpl (err) OK
Test e152_1.zpl (err) OK
Test e152_2.zpl (err) OK
Test e153.zpl (err) OK
Test e154.zpl (err) OK
Test e155.zpl (err) OK
Test e156.zpl (err) OK
Test e157.zpl (err) OK
Test e159.zpl (err) OK
Test e160.zpl (err) OK
Test e161.zpl (err) OK
Test e163.zpl (err) OK
Test e168.zpl (err) OK
Test e170.zpl (err) OK
Test e171.zpl (err) OK
Test e172.zpl (err) OK
Test e173_1.zpl (err) OK
Test e173_2.zpl (err) OK
Test e173_3.zpl (err) OK
Test e174_1.zpl (err) OK
Test e174_2.zpl (err) OK
Test e174_3.zpl (err) OK
Test e177.zpl (err) OK
Test e179.zpl (err) OK
Test e181.zpl (err) OK
Test e182.zpl (err) OK
Test e183.zpl (err) OK
Test e184.zpl (err) OK
Test e185.zpl (err) OK
Test e188_1.zpl (err) OK
Test e188_2.zpl (err) OK
Test e189.zpl (err) OK
Test e190.zpl (err) OK
Test e191.zpl (err) OK
Test e192.zpl (err) OK
Test e193.zpl (err) OK
Test e197_1.zpl (err) OK
Test e197_2.zpl (err) OK
Test e197_3.zpl (err) OK
Test e198_1.zpl (err) OK
Test e198_2.zpl (err) OK
Test e199.zpl (err) OK
Test e201_1.zpl (err) OK
Test e201_2.zpl (err) OK
Test e204.zpl (err) OK
Test e207.zpl (err) OK
Test e208.zpl (err) OK
Test e209.zpl (err) OK
Test e210.zpl (err) OK
Test e211.zpl (err) OK
Test e212.zpl (err) OK
Test e214.zpl (err) OK
Test e217.zpl (err) OK
Test e218.zpl (err) OK
Test e219.zpl (err) OK
Test e220.zpl (err) OK
Test e222_1.zpl (err) OK
Test e222_2.zpl (err) OK
Test e401.zpl (err) OK
Test e403.zpl (err) OK
Test e700_1.zpl (err) FAIL (ignored)
Test e700_2.zpl (err) FAIL (ignored)
Test e700_3.zpl (err) FAIL (ignored)
Test e701.zpl (err) FAIL (ignored)
Test e702_1.zpl (err) FAIL (ignored)
Test e702_2.zpl (err) FAIL (ignored)
Test e702_3.zpl (err) FAIL (ignored)
Test e800.zpl (err) FAIL (ignored)
Test e802.zpl (err) FAIL (ignored)
Test e900.zpl (err) OK
FAILURE! Only 194 of 195 tests passed
```

### Additional context

This also breaks the ortools build, @andersk.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.0.0, macOS 26.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixpkgs-24.11-darwin, nixpkgs-24.11-darwin-24.11-darwin"`
 - nixpkgs: `/nix/store/vamhlqc3jm8xsm4b725klmknzgfri3f3-nixpkgs-24.11-darwin/nixpkgs`

### Notify maintainers

@FettGoenner 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/468912
