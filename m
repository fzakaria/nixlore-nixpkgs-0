From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: skyscraper: can't load sqlite driver
Date: Mon, 08 Dec 2025 02:22:50 +0000
Message-ID: <468852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468852
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Skyscraper can't load the SQLite driver, and therefore can't import from GameBase files.

### Steps to reproduce

1. Download a GameBase database
2. Follow the [instructions upstream](https://gemba.github.io/skyscraper/CONFIGINI/#gamebasefile) to convert it to a SQLite file
  1. Note: the script for this isn't included in the Nix package
3. Run [the appropriate command to scrape using the GameBase DB](https://gemba.github.io/skyscraper/SCRAPINGMODULES/#gamebase-db)
4. Observe that it fails to open the database with the error given.

### Expected behaviour

Skyscraper should be able to open the 

### Screenshots

_No response_

### Relevant log output

```console
 WARN: QSqlDatabase: QSQLITE driver not loaded
 WARN: QSqlDatabase: available drivers:
 CRIT: Connection with database failed. Terminating.
 CRIT: QSqlError("", "Driver not loaded", "Driver not loaded")
 WARN: QSqlQuery::prepare: database not open
 WARN: QSqlQuery::prepare: database not open
 WARN: QSqlQuery::prepare: database not open
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59-xanmod1, NixOS, 26.05 (Yarara), 26.05.20251130.2d293cb-patched`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.13.2) 2.32.4`
 - nixpkgs: `/nix/store/ibbb1fi5gm4f1d79xqadajzjazpmc484-source`



### Notify maintainers

@ASHGOLDOFFICIAL 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/468852
