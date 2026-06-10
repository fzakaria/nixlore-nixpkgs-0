From: "cielavenir" <cielavenir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker: cannot pull image if credential-helper exists in current directory
Date: Wed, 10 Jun 2026 10:41:18 +0000
Message-ID: <530304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530304
X-GitHub-Login: cielavenir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

```
error getting credentials - err: exec: "docker-credential-secretservice": cannot run executable found relative to current directory, out: ``
```

### Steps to reproduce

$ ls docker-credential-secretservice
docker-credential-secretservice
$ docker pull docker.private/[redacted]
error getting credentials - err: exec: "docker-credential-secretservice": cannot run executable found relative to current directory, out: ``

### Expected behaviour

./docker-credential-secretservice is ignored

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

btw, thanks to that binaries on current directory is refused, this is not unexpected code execution.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57+deb13-amd64, Debian GNU/Linux, 13 (trixie), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.0`
 - nixpkgs: `/nix/store/fk5dycdh36x8l3ibyay7l4wjr67jjc85-nixpkgs/nixpkgs`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/530304
