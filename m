From: "fabiancholewinski1234" <fabiancholewinski1234@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/services/networking/privoxy.nix: listen-address cannot be specified multiple times
Date: Sat, 20 Sep 2025 17:46:20 +0000
Message-ID: <444717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444717
X-GitHub-Login: fabiancholewinski1234
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

Privoxy allows to specify `listen-address` multiple times:

> You can use this statement multiple times to make Privoxy listen on more ports or more IP addresses. Suitable if your operating system does not support sharing IPv6 and IPv4 protocols on the same socket.
> https://www.privoxy.org/user-manual/config.html#LISTEN-ADDRESS

However, the Nixos modules forces the type to be a single string and does not allow a list of strings like for other options.

### Steps to reproduce

```
```

### Expected behaviour

Creating a privoxy config with multiple `listen-address` entries

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

NixOS 25-05

### Notify maintainers


@rnhmjoj

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/444717
