From: "spencerjanssen" <spencerjanssen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-runner: missing Node24 runtime
Date: Sun, 17 Aug 2025 04:24:40 +0000
Message-ID: <434372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434372
X-GitHub-Login: spencerjanssen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

[v2.327.1](https://github.com/actions/runner/releases/tag/v2.327.1) of the GitHub Actions Runner has added support for Node24 but the `github-runner` Nix package does not have it. Actions (such as [actions/checkout v5.0.0](https://github.com/actions/checkout/releases/tag/v5.0.0)) fail.



### Steps to reproduce

Use a Node 24 action with a self-hosted actions runner using the `github-runner` v2.327.1 from nixpkgs.

### Expected behaviour

The Node24 action should run successfully.

### Screenshots

_No response_

### Relevant log output

```console
From a self-hosted runner executing actions/checkout v5.0.0:


Error: An error occurred trying to start process '/nix/store/68fcyg26ba6h36h444n6f6y3z9j8fcpd-github-runner-2.327.1/lib/externals/node24/bin/node' with working directory '...'. No such file or directory
```

### Additional context

I'm going to try fixing this. I should have a PR shortly!

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.11 (Xantusia), 25.11.20250814.fbcf476`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/store/75d0qr8zvhv921ili0y2fqxa5drk9xpi-source`

### Notify maintainers

@veehaitch @kfollesdal @aanderse @zimbatm 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/434372
