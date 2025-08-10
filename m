From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darktable: dependency libsoup-2.4 insecure
Date: Sun, 10 Aug 2025 17:59:04 +0000
Message-ID: <432583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432583
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Libsoup-2.4 is marked insecure, darktable depends on it:

```
    └───/nix/store/51x6zk5j3aivfps0j35y47gy3fv4k6ka-darktable-5.2.0
        └───/nix/store/h4ajc7ihwag1qn3dl5sdsk8hfxj0iifp-osm-gps-map-1.2.0
            └───/nix/store/xvi9xb4vgwhz1q3rw877x1c8y14spf60-libsoup-2.74.3
```

### Steps to reproduce

Try to build it, it will fail.

### Expected behaviour

That darktable uses secure dependencies.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

- Unstable (25.11)

### System metadata

- Unstable (25.11)

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/432583
