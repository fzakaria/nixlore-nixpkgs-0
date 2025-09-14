From: "LucaFulchir" <LucaFulchir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: exaile: plugin says "TLS Support is not available"
Date: Sun, 14 Sep 2025 10:51:41 +0000
Message-ID: <442879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442879
X-GitHub-Login: LucaFulchir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I installed `exaile` with the optional `wikipediaSupport` enabled.

It can't load any wikipedia pages, it just gives a blank page with "TLS Support is not available"

### Steps to reproduce

* install exaile with optional `wikipediaSupport`
* start `exaile`
* play anything, go to the `wikipedia` left tab

### Expected behaviour

full wikipedia page about the band is displayed

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I found the same error for an unrelated package, turns out it's about `glib-networking` not being loaded.

Starting exaile with something like:
```bash
GIO_MODULE_DIR=/nix/store/l0yn2hfcwgx3kbb7jjam9lni0kpqxkc2-glib-networking-2.80.1/lib/gio/modules exaile
```

actually works. But it should probably be integrated in how the program is started

...now if I could get the `lyricsmania` plugin to work too...

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.11, NixOS, 25.05 (Warbler), 25.05.20250826.4e7667a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.11, nixos-unstable"`
 - nixpkgs: `/nix/store/7swmjsxz9m2gamk8q5m0m2byb2gq35v5-source`
```

### Notify maintainers

@ryneeverett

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
GitHub: https://github.com/NixOS/nixpkgs/issues/442879
