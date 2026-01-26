From: "nihklas" <nihklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_angular-language-server_20.3.0_=E2=86=92_21.1.1?=
Date: Mon, 26 Jan 2026 13:33:47 +0000
Message-ID: <484020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484020
X-GitHub-Login: nihklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Package name

angular-language-server

### Upstream version

21.1.1

### Nixpkgs version

20.3.0

### Changelog

https://github.com/angular/angular/blob/main/vscode-ng-language-service/CHANGELOG.md

### Additional context

The Repository got merged into the main angular monorepo (https://github.com/angular/angular). This means the URL and build instructions need to be changed accordingly. Also the releases don't include the .vsix file directly anymore, so the package needs to be build. This requires Bazel 8.5.1 but nixpkgs only includes Bazel 8.5.0. It also needs nodejs and pnpm, but they seem to be available with an appropriate version. I cant say anything else about the build requirements as i am not familiar with Bazel or monorepo building in general.

Version 21.0.9 of angular should be the latest version still buildable with Bazel 8.5.0, so if the update of Bazel is a blocker, I would like the language server to still be updated to v21 because they have to match the angular version used and we are upgrading our projects to angular v21 soon

### Notify maintainers

@tricktron

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/484020
