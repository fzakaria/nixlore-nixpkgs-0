From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amp-cli: breaking changes in the npm package will land soon
Date: Sun, 17 May 2026 03:03:36 +0000
Message-ID: <521150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521150
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

https://ampcode.com/news/npm-package-changes

> The CLI's npm package will now contain the executable instead of sources.

> The Amp CLI is now [@ampcode/cli](https://www.npmjs.com/package/@ampcode/cli) (was [@sourcegraph/amp](https://www.npmjs.com/package/@sourcegraph/amp))

It looks to me like this will break the [nixpkgs packaging strategy for this package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/am/amp-cli/package.nix), which involves a NodeJS wrapper script that executes `@sourcegraph/amp` as if it were JavaScript.

### Steps to reproduce

N/A

### Expected behaviour

N/A

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

N/A

### Notify maintainers

@keegancsmith 
@burmudar 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/521150
