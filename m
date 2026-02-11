From: "jesseylin" <jesseylin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bmake-20251111
Date: Wed, 11 Feb 2026 14:44:21 +0000
Message-ID: <489431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489431
X-GitHub-Login: jesseylin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Since yesterday the fetchurl (https://www.crufty.net/ftp/pub/sjg/bmake-20251111.tar.gz) for this package has been down. Any mirrors?

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
structuredAttrs is enabled

trying https://www.crufty.net/ftp/pub/sjg/bmake-20251111.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- ->
curl: (7) Failed to connect to www.crufty.net port 443 after 149 ms: Could not connect to server
Warning: Problem (retrying all errors). Will retry in 1 seconds. 3 retries 
Warning: left.
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- ->
curl: (7) Failed to connect to www.crufty.net port 443 after 145 ms: Could not connect to server
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
Warning: left.
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- ->
curl: (7) Failed to connect to www.crufty.net port 443 after 147 ms: Could not connect to server
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retries 
Warning: left.
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- ->
curl: (7) Failed to connect to www.crufty.net port 443 after 136 ms: Could not connect to server
error: cannot download bmake-20251111.tar.gz from any mirror
```

### Additional context

_No response_

### System metadata

```
unpacking 'github:NixOS/nixpkgs/c05d2232d2feaa4c7a07f1168606917402868195' into the Git cache...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.15.2) 2.33.1`
 - nixpkgs: `/nix/store/kryh957v2b6x55dykls48vzrq5f0i869-source`
```

### Notify maintainers

@thoughtpolice 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/489431
