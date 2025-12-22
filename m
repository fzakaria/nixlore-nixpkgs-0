From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/matrix-conduit: should default to rocksdb
Date: Mon, 22 Dec 2025 08:19:51 +0000
Message-ID: <473214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473214
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I've been self-hosting Matrix using Conduit and data directory is over 42GB now with `conduit.db` file itself being 42GB. I asked on the Conduit Matrix channel, and I was told that I should be using rocksdb db backend, not sqlite, as it results in much smaller database size. I was surprised, because I did not change database backend settings, and was just running on defaults. And indeed NixOS defaults to sqlite: https://search.nixos.org/options?channel=25.11&show=services.matrix-conduit.settings.global.database_backend&query=conduit

### Steps to reproduce

Run `matrix-conduit` for a year or two.

### Expected behaviour

Smaller disk space usage.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

N/A

### Notify maintainers

      @pstn
      @SchweGELBin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/473214
