From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_modrinth-app-unwrapped_(modrinth-app)_0.9.5_?= =?utf-8?q?=E2=86=92_0.10.3?=
Date: Wed, 16 Jul 2025 10:36:33 +0000
Message-ID: <425751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425751
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Package name

modrinth-app-unwrapped

### Upstream version

0.10.3

### Nixpkgs version

0.9.5

### Changelog

https://modrinth.com/news/changelog/app/0.10.3

### Additional context

since 0.10.0 the app has gotten a number of updates with bug fixes and a new feature, the full changelog being available at https://modrinth.com/news/changelog?filter=app 

i know that the package is supposed to be automatically updated by the @r-ryantm bot i diligently kept checking https://nixpkgs-update-logs.nix-community.org/~supervisor/queue.html but upon moving up in the queue neither of the packages were updated and instead moved back again to the bottom of the queue

i actually tried to build modrinth-app-unwrapped myself in my own config with it updated to 0.10.3 (simply changed the version number and hashes) but wasn't able to do it as it kept failing with gradle not finding the JAVA_HOME variable at the last home stretch; otherwise i would've PR'd in the update myself. if you could tell me how to adequately spin up a local package of this that builds successfully i could help with the updating maybe? (though i'm still not well versed in nix and nixos so be easy on me hehe)

### Notify maintainers

@getchoo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/425751
