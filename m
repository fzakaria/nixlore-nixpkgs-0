From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/kea: include in settings
Date: Thu, 02 Jul 2026 06:55:43 +0000
Message-ID: <537699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537699
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

In settings it's impossible to specify files inclusion:

Kea docs: https://kea.readthedocs.io/en/latest/arm/config.html#configuration-files-inclusion

It's a very useful feature as for example you could keep your static leases in a separate static file, apart from nixos configuration.

### Steps to reproduce

-

### Expected behaviour

there should be a way to declare:
```
<?include "[PATH]"?>
```
-

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

current nixpkgs master

### Notify maintainers

@mweinelt
@fpletz
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/537699
