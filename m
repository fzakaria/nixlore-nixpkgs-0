From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: curl: pkgsStatic.curl produces dynamically-linked curl
Date: Thu, 25 Jun 2026 06:29:35 +0000
Message-ID: <535152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535152
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`pkgs.pkgsStatic.curl` produces the dynamically-linked curl, identical to `pkgs.curl`.

### Steps to reproduce

* Create a nix-shell that contains `pkgsStatic.curl`.
* Run `ldd $(which curl)`


### Expected behaviour

Either a statically-linked curl binary.

Or, a build error in case this is not possible.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Executed on a Debian system, but fetched a recent commit from nixos-unstable:

```
  fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/9ae611a455b90cf061d8f332b977e387bda8e1ca.tar.gz";
    sha256 = "sha256:1znw228lgab6jw7kqsd2vvcryp0wsg2714p33lg74zm5ffaidpwr";
  },
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.94+deb13-amd64, Debian GNU/Linux, 13 (trixie), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.3`
 - nixpkgs: `not found`


### Notify maintainers

@Scrumplex @balsoft @andir @leona-ya @pyrox0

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
GitHub: https://github.com/NixOS/nixpkgs/issues/535152
