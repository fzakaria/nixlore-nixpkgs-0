From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hqplayer-desktop
Date: Sun, 21 Dec 2025 16:14:22 +0000
Message-ID: <472997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472997
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

build the src attribute with no cache

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
✦ ❮ nix-build --expr 'with import /home/jrestivo/dev/nixpkgs2 {config.allowUnfree = true;}; hqplayer-desktop.src' --substituters ""
this derivation will be built:
  /nix/store/ih7fh26k8l5s7ch71xpfjb26v6z3hdyg-hqplayer5desktop_5.13.0-35_amd64.deb.drv
building '/nix/store/ih7fh26k8l5s7ch71xpfjb26v6z3hdyg-hqplayer5desktop_5.13.0-35_amd64.deb.drv'...
structuredAttrs is enabled

trying https://signalyst.com/bins/noble/hqplayer5desktop_5.13.0-35_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:--  0:00:01 --:--:--     0
curl: (22) SSL certificate OpenSSL verify result: self-signed certificate in certificate chain (19)
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
```

### Additional context

I checked here https://signalyst.com/downloads/ and there is a download option but I'm not sure how to get a link for it...

Partially addresses #471645 

### System metadata

N/A

### Notify maintainers

@lovesegfault 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/472997
