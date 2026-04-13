From: "Nothing4You" <Nothing4You@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: trufflehog: fails to run analyze
Date: Mon, 13 Apr 2026 11:30:40 +0000
Message-ID: <509527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509527
X-GitHub-Login: Nothing4You
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`trufflehog analyze` fails to run:
```
/run/current-system/sw/bin/trufflehog analyze
🐷🔑🐷  TruffleHog. Unearth your secrets. 🐷🔑🐷

2026-04-13T13:27:51+02:00	error	trufflehog	error running scan	{"error": "invalid command: analyze"}
```

Running trufflehog via homebrew works:
```
/opt/homebrew/bin/trufflehog analyze
       Select an analyzer type

    │ Airbrake
      AirtableOAuth
      AirtablePat
      Anthropic
# ...
```

Both are running the same version:
```
/run/current-system/sw/bin/trufflehog --version
trufflehog 3.94.3
/opt/homebrew/bin/trufflehog --version
trufflehog 3.94.3
```

### Steps to reproduce

Run `trufflehog analyze`

### Expected behaviour

analyzer starts

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/f9zw9nsp96n5zlfr2cwl8msrd1mfbzm1-source`

### Notify maintainers

@fabaff @sarcasticadmin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/509527
