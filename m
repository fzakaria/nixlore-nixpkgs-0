From: "Martin1887" <Martin1887@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnomeExtensions.pop-shell does not work anymore (GNOME 51+)
Date: Fri, 04 Dec 2026 18:13:47 +0000
Message-ID: <597596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597596
X-GitHub-Login: Martin1887
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

The pop-shell repository has not been updated for years except to change the GNOME compatible versions, but GNOME 51 introduced breaking changes and it is not being adapted (although some forks exist).

Therefore, `gnomeExtensions.pop-shell` package should be removed from nixos-26-11 and more recent branches.

### Steps to reproduce

1. The repository is not updated and the extension is not compatible with GNOME 51.

### Minimal reproducer

```nix

```

### Expected behaviour

A non-working package is not available in Nixpkgs. Consider adding some of the forks.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

NixOS 26.11.

### Notify maintainers




### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

_No response_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/597596
