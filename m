From: "jamessewell" <jamessewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgresql.pg_config: sysconfdir not pointing at NixOS configuration's postgresql.conf
Date: Tue, 26 Aug 2025 03:10:41 +0000
Message-ID: <436992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436992
X-GitHub-Login: jamessewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When I use this `pg_config` isn't configured correctly:

```
$ nix-shell -p postgresql_17 postgresql_17.pg_config
$ pg_config --sysconfdir
/etc/postgresql
```

This should be pointing at the `/nix` dir where `postgresql.conf` is kept.

### Steps to reproduce

See above.

### Expected behaviour

See above

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.30.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/pdmca6n2mj6cc1am43hm1fmanv73hq0h-nixpkgs/nixpkgs`

### Notify maintainers

@NixOS/postgres 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/436992
