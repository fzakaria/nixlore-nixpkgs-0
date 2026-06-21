From: "zwang20" <zwang20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `i686-linux.indilib`
Date: Sun, 21 Jun 2026 03:49:41 +0000
Message-ID: <533813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533813
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```bash
nix build nixpkgs#legacyPackages.i686-linux.indilib
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Start  9: XmlAwaiter.SimpleAttribute
 9/28 Test  #9: XmlAwaiter.SimpleAttribute .................................   Passed    0.00 sec
      Start 10: IndiserverSingleDriver.MissingDriver
10/28 Test #10: IndiserverSingleDriver.MissingDriver .......................   Passed    0.01 sec
      Start 11: IndiserverSingleDriver.ReplyToPing
11/28 Test #11: IndiserverSingleDriver.ReplyToPing .........................   Passed    0.01 sec
      Start 12: IndiserverSingleDriver.DontLeakFds
12/28 Test #12: IndiserverSingleDriver.DontLeakFds .........................   Passed    0.02 sec
      Start 13: IndiserverSingleDriver.DontForwardUnaskedBlobDefToClient
13/28 Test #13: IndiserverSingleDriver.DontForwardUnaskedBlobDefToClient ...   Passed    0.01 sec
      Start 14: IndiserverSingleDriver.DontForwardOtherBlobDefToClient
14/28 Test #14: IndiserverSingleDriver.DontForwardOtherBlobDefToClient .....   Passed    0.01 sec
      Start 15: IndiserverSingleDriver.DropMisbehavingDriver
15/28 Test #15: IndiserverSingleDriver.DropMisbehavingDriver ...............   Passed    0.01 sec
      Start 16: IndiserverSingleDriver.ForwardBase64BlobToIPClient
16/28 Test #16: IndiserverSingleDriver.ForwardBase64BlobToIPClient .........   Passed    0.09 sec
      Start 17: IndiserverSingleDriver.SnoopDriverPropertie
17/28 Test #17: IndiserverSingleDriver.SnoopDriverPropertie ................   Passed    0.02 sec
      Start 18: IndiserverSingleDriver.ForwardBase64BlobToUnixClient
18/28 Test #18: IndiserverSingleDriver.ForwardBase64BlobToUnixClient .......   Passed    0.01 sec
      Start 19: IndiserverSingleDriver.ForwardAttachedBlobToUnixClient
19/28 Test #19: IndiserverSingleDriver.ForwardAttachedBlobToUnixClient .....   Passed    0.02 sec
      Start 20: IndiserverSingleDriver.ForwardAttachedBlobToIPClient
20/28 Test #20: IndiserverSingleDriver.ForwardAttachedBlobToIPClient .......   Passed    0.26 sec
      Start 21: IndiserverSingleDriver.ForwardAttachedBlobToDriver
21/28 Test #21: IndiserverSingleDriver.ForwardAttachedBlobToDriver .........   Passed    0.04 sec
      Start 22: TestClientQueries.ServerForwardRequest
22/28 Test #22: TestClientQueries.ServerForwardRequest .....................   Passed    0.01 sec
      Start 23: TestClientQueries.ServerForwardRequestOfHalfDeadClient
23/28 Test #23: TestClientQueries.ServerForwardRequestOfHalfDeadClient .....   Passed    0.02 sec
      Start 24: TestIndiSetProperties.SetFirstPropertyUntyped
24/28 Test #24: TestIndiSetProperties.SetFirstPropertyUntyped ..............   Passed    0.02 sec
      Start 25: TestIndiSetProperties.SetFirstPropertyTyped
25/28 Test #25: TestIndiSetProperties.SetFirstPropertyTyped ................   Passed    0.03 sec
      Start 26: TestIndiSetProperties.SetLastProperty
26/28 Test #26: TestIndiSetProperties.SetLastProperty ......................   Passed    0.03 sec
      Start 27: TestIndiSetProperties.SetLastPropertyTyped
27/28 Test #27: TestIndiSetProperties.SetLastPropertyTyped .................   Passed    0.01 sec
      Start 28: IndiclientTcpConnect.ClientConnect
28/28 Test #28: IndiclientTcpConnect.ClientConnect .........................   Passed    0.05 sec

96% tests passed, 1 tests failed out of 28

Total Test time (real) =   1.45 sec

The following tests FAILED:
          5 - test-scopesim (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8
```

### Additional context

[k9r39vwn9372zmz64h9ccj6y5yf69nic-indilib-2.2.0.drv](https://github.com/user-attachments/files/29170703/k9r39vwn9372zmz64h9ccj6y5yf69nic-indilib-2.2.0.log)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`

### Notify maintainers

@sheepforce @returntoreality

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
GitHub: https://github.com/NixOS/nixpkgs/issues/533813
