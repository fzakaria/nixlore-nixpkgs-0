From: "joaosreis" <joaosreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discord: corrupted app on macOS
Date: Tue, 21 Jul 2026 20:42:30 +0000
Message-ID: <544338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544338
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Since [ff36900ebeebee157762ef16afe72aa3f3bd140d](https://github.com/NixOS/nixpkgs/commit/ff36900ebeebee157762ef16afe72aa3f3bd140d), I can't open the resulting macOS app, with the system complaining that the app is damaged.

### Steps to reproduce

1. Build any `discord` version after [ff36900ebeebee157762ef16afe72aa3f3bd140d](https://github.com/NixOS/nixpkgs/commit/ff36900ebeebee157762ef16afe72aa3f3bd140d) was applied.
2. Launch it.

### Expected behaviour

Successful application launch.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.35.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/7j1q60m17gf95k3s0gk2qvjqygnp1q36-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@Artturin @4evy @Infinidoge @jopejoe1 @Scrumplex

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544338
