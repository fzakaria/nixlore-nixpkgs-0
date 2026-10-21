From: "lufia" <lufia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-app-engine-go-sdk: upstream package has been deleted
Date: Wed, 21 Oct 2026 17:34:06 +0000
Message-ID: <576930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576930
X-GitHub-Login: lufia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

In 2017, I added [this package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/go/google-app-engine-go-sdk/package.nix) at https://github.com/NixOS/nixpkgs/pull/25856

Afterwards, Google migrated this SDK to *gcloud* then the upstream url described in [this package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/go/google-app-engine-go-sdk/package.nix) is no longer valid.

- https://storage.googleapis.com/appengine-sdks/featured/go_appengine_sdk_linux_amd64-1.9.61.zip
- https://storage.googleapis.com/appengine-sdks/featured/go_appengine_sdk_darwin_amd64-1.9.61.zip

So I think it is better to delete this package.

### Steps to reproduce

Please refer to the URLs above

### Minimal reproducer

```nix

```

### Expected behaviour

The old package is deleted.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

Nothing

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576930
