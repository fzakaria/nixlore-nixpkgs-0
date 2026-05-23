From: "thislooksfun" <thislooksfun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: 1password
Date: Sat, 23 May 2026 06:04:09 +0000
Message-ID: <523257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523257
X-GitHub-Login: thislooksfun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Build a system on 56c666e108467d87d13508936aade6d567f2a501 with `programs._1password.enable = true;` and `programs._1password-gui.enable = true;`
2. Observe the error

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/ck775h1jcwxq7snwx314fjl9xf1dy789-1password-8.12.21.x64.tar.gz.drv':
         specified: sha256-+TNkHD+CEODImJqxsvYO008UYqOAyrFpfXiaI5zYuDs=
            got:    sha256-JwiMi2iozP6jWSIUtgXla86aSAhuUob7snqtUbeXPpI=
```

### Additional context

I might have gotten the answer to the Hydra question wrong. [The search](https://hydra.nixos.org/search?query=1password) only shows the first 10 results, and none of them were a match.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.26, NixOS, 26.05 (Yarara), 26.05.20260505.bc57aba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/bing5zyrylvp5s1bwwbzz89w1vn589jx-source`


### Notify maintainers

_1password-gui: @khaneliman @timstott @bdd
_1password-cli: @joelburget @khaneliman @savtrip

Not sure which of these two packages actually caused the failure, so I'm tagging both to be safe. Sorry if I got it wrong, but given the severity of the potential impact due to the package + error in question, I'd rather tag too many people than not enough.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/523257
