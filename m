From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_imapsync_2.290_=E2=86=92_2.314?=
Date: Tue, 23 Dec 2025 04:13:29 +0000
Message-ID: <473490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473490
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Package name

imapsync

### Upstream version

2.314

### Nixpkgs version

2.290

### Changelog

https://imapsync.lamiral.info/S/news.shtml

### Additional context

> 2.314 (2025/09/23)
Docker context: Logging is on by default.
Enhancement: Added a Debian package for easy Debian installations.
Enhancement: Added many options to --extra, the ones allowed in CGI context.
Enhancement: Added inline help when the sync needs --delete2 again
Enhancement: Added a printing in firstline_or_string() saying if the output is the string itself or the first line of the file. Valuable in Docker context where --oauthaccesstoken 1or2 value being a file containing a string or directly the string is not obvious.
Enhancement: --sufolder2 FOO --delete2folders adds --delete2foldersonly m{FOO}. It facilitates syncing strictly to subfolders.
Enhancement: Added --testslive2 which is the reverse of --testslive. Useful to back and forth tests.
Enhancement: In --extra can be passed --delete2folders --delete1emptyfolders --delete2duplicates --delete2 --delete1 --expunge1 --expunge2 --syncduplicates --skipcrossduplicates --debugcrossduplicates --useheader --errorsmax --folder --oauthaccesstoken1 --oautha ccesstoken2 --ssl1 --ssl2 --tls1 --tls2 --compress1 --compress2 --debugimap --debugflags. I am not sure of this goodness...
Usability: Added --idatefromheader for --gmail2 and --gmail1 --gmail2, unless --noidatefromheader
Bug fix: Added STARTTLS detection in sub connect_imap(), like in sub login_imap()
Bug fix: All Gmail labels prints are now done with --debuglabels only.
Bug fix: Rewrote entirely sub make_valid_directory(); now it adds a chmod 755 if needed. Useful for LOG_imapsync/ sometimes.
Refactoring: Deglobalized @folderrec, now $mysync->{ folderrec }

### Notify maintainers

@pSub @motiejus

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/473490
