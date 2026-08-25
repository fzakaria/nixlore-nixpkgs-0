From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: notmuch
Date: Tue, 25 Aug 2026 22:35:58 +0000
Message-ID: <556557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556557
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

In #556299, we bump `pkgs.emacs` from Emacs 30 to Emacs 31.  notmuch fails to build with that PR due to a test failure.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
notmuch> T450-emacs-show: Testing emacs notmuch-show view
[...]
notmuch>  FAIL   id buttonization
notmuch>        --- T450-emacs-show.21.EXPECTED 2026-08-25 22:35:12.974817641 +0000
notmuch>        +++ T450-emacs-show.21.OUTPUT   2026-08-25 22:35:12.974817641 +0000
notmuch>        @@ -20,7 +20,7 @@
notmuch>         "
notmuch>         id:)
notmuch>         id:
notmuch>        -cid:xxx
notmuch>        +<<cid:xxx>>
notmuch>         <<mid:abc>> <<mid:abc/def>>
notmuch>         <<mid:abc%20def>>
notmuch>         <<mid:abc>>. <<mid:abc>>, <<mid:abc>>;
notmuch> nil
```
### Additional context

Upstream commit f5e58cdb9b93b10ac32379b36b452532a32b8ece ([github mirror](https://github.com/notmuch/notmuch/commit/f5e58cdb9b93b10ac32379b36b452532a32b8ece)) mark that test as "known broken" and "fixes" the build.

### System metadata

not needed

### Notify maintainers

@flokli @puckipedia

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/556557
