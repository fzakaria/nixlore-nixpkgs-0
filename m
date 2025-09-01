From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: multipass: failed to open file multipass_root_cert.pem
Date: Mon, 01 Sep 2025 07:59:57 +0000
Message-ID: <439105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439105
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When I run `multipass` (with no or any parameter) I get the error message:

```
[error] [client] Caught an unhandled exception: failed to open file '/usr/local/etc/multipassd/multipass_root_cert.pem': Permission denied(13)
```

The file is owned by root.

```
-rwxr--r-- 1 root root 688 Sep  1 09:02 /usr/local/etc/multipassd/multipass_root_cert.pem
```



### Steps to reproduce

- Turn on the module `virtualisation.multipass.enable = true;`
- Run `multipass`

### Expected behaviour

Multipass running in user space.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I tested multipass 1.16 and 1.6.1.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.15.9, NixOS, 25.11 (Xantusia), 25.11.20250830.d7600c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.30.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/v8fij0lkmmpkr3sb0vbrf5q589q6fw2q-8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source`



### Notify maintainers

@jnsgruk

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
GitHub: https://github.com/NixOS/nixpkgs/issues/439105
