From: "Blooym" <Blooym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kreya
Date: Sat, 12 Sep 2026 15:55:18 +0000
Message-ID: <562629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562629
X-GitHub-Login: Blooym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

Any attempt to build the package fails due to being unable to obtain the source tarball.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
> trying https://stable-downloads.kreya.app/1.19.1/Kreya-linux-x64.tar.gz
>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
>                                  Dload  Upload  Total   Spent   Left   Speed
>   0      0   0      0   0      0      0      0                              0
> curl: (22) The requested URL returned error: 404
> Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
>   0      0   0      0   0      0      0      0                              0
> curl: (22) The requested URL returned error: 404
> Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
>   0      0   0      0   0      0      0      0                              0
> curl: (22) The requested URL returned error: 404
> Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
>   0      0   0      0   0      0      0      0                              0
> curl: (22) The requested URL returned error: 404
> error: cannot download Kreya-linux-x64.tar.gz from any mirror
```

### Additional context

This issue can be fixed by updating the package to a newer version, however the fact that older builds are removed from the CDN may become a future concern.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.4-zen2, NixOS, 26.05 (Yarara), 26.05.20260911.21a67dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2`


### Notify maintainers

@maxmosk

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
GitHub: https://github.com/NixOS/nixpkgs/issues/562629
