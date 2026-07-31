From: "NikoPit" <NikoPit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qq
Date: Fri, 31 Jul 2026 13:26:44 +0000
Message-ID: <547758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547758
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Install the `qq` package

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
┃        > trying https://qqdl.gtimg.cn/qqfile/QQNT/9.9.31/release/00e6a3e7/QQ_3.2.29_260528_amd64_01.deb
┃        >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
┃        >                                  Dload  Upload  Total   Spent   Left   Speed
┃        >   0      0   0      0   0      0      0      0                              0
┃        > curl: (22) The requested URL returned error: 404
┃        > Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
┃        >   0      0   0      0   0      0      0      0                              0
┃        > curl: (22) The requested URL returned error: 404
┃        > Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
┃        >   0      0   0      0   0      0      0      0                              0
┃        > curl: (22) The requested URL returned error: 404
┃        > Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
┃        >   0      0   0      0   0      0      0      0                              0
┃        > curl: (22) The requested URL returned error: 404
┃        > error: cannot download QQ_3.2.29_260528_amd64_01.deb from any mirror
```

### Additional context

I was unable to find the hydra job of this package.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260714.18b9261`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/klbzxibpzfh6qqvn78axh0373zl4kkrh-source`

### Notify maintainers

@Bot-wxt1221
@fee1-dead
@Prince213
@ryan4yin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/547758
