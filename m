From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anyrun: version 25.9.0 - no search results, plugins don't load
Date: Thu, 11 Sep 2025 18:58:31 +0000
Message-ID: <442137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442137
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

see title

### Steps to reproduce

1. Copy `config.ron` and `style.css` from `${pkgs.anyrun}/share/doc/anyrun/examples/` into  `~/.config/anyrun/`
2. Run `anyrun`
3. Error messages below
4. Try to search for any application
5. No results

### Expected behaviour

it works

### Screenshots



### Relevant log output

```console
[anyrun] Failed to locate library for plugin libapplications.so, not loading
[anyrun] Failed to locate library for plugin libsymbols.so, not loading
[anyrun] Failed to locate library for plugin libshell.so, not loading
[anyrun] Failed to locate library for plugin libtranslate.so, not loading
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:949: FINISHME: support YUV colorspace with DRM format modifiers
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:981: FINISHME: support more multi-planar formats with DRM modifiers
```

### Additional context

This regressed from #437491 which worked fine.

### System metadata

x86_64-linux

### Notify maintainers

@khaneliman @NotAShelf 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/442137
