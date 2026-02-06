From: "Phantomwise" <Phantomwise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_yt-dlp_2026.01.31_=E2=86=92_2026.02.04?=
Date: Fri, 06 Feb 2026 05:41:24 +0000
Message-ID: <487534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487534
X-GitHub-Login: Phantomwise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Package name

yt-dlp

### Upstream version

2026.02.04

### Nixpkgs version

2026.01.31

### Changelog

https://github.com/yt-dlp/yt-dlp/releases/tag/2026.02.04

### Additional context

Youtube is broken (again 😢) with some players, see upstream issue `https://github.com/yt-dlp/yt-dlp/issues/15814`
Fixed in the latest release (see changelog)

In the meantime, the issue thread recommends manually specifying the JS variant of the tv player as a workaround
>As a workaround you can add this your command:
>```
>--extractor-args "youtube:player_js_variant=tv"
>```

(Worked for me)

### Notify maintainers

@SuperSandro2000 @FlameFlag 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/487534
