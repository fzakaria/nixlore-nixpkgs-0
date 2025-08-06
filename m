From: "bartman" <bartman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[25.05]_Update_Request:_ollama_0.9.6_=E2=86=92_0.11.3?=
Date: Wed, 06 Aug 2025 17:56:00 +0000
Message-ID: <431519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431519
X-GitHub-Login: bartman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Package name

ollama

### Upstream version

0.11.3

### Nixpkgs version

0.9.6

### Changelog

_No response_

### Additional context

I'm running stable 25.05 release of NixOS.

I could live with the old version if upstream didn't require me to update to pull a new model.

```
❯ ollama pull gpt-oss:latest
pulling manifest
Error: pull model manifest: 412:

The model you are attempting to pull requires a newer version of Ollama.

Please download the latest version at:

        https://ollama.com/download
```

I'm aware that I could add unstable version of this package (and its dependencies), but I'd prefer to not do this.  If an update to 25.05 is not possible I'd consider a custom overlay that uses a github link to pull the sources, and builds locally.  I think that's an option -- correct me if I'm wrong here.



### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/431519
