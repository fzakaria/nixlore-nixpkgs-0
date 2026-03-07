From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: element-desktop: spellcheck doesn't work after restart until re-enabled
Date: Sat, 07 Mar 2026 15:29:34 +0000
Message-ID: <497594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497594
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

About 2 weeks ago I updated NixOS and noticed that spellcheck in `element-desktop` no longer works. But after I toggled it twice, it suddenly came back to life. Before it just worked by itself.

### Steps to reproduce

1. Install `element-desktop`
2. Open and log in
3. Turn on spellcheck in settings
4. Restart app or machine
5. Write misspelled word
6. It's not squiggled
7. Turn off and on spellcheck
8. Write misspelled word
9. It's squiggled now

### Expected behaviour

Spellcheck should work right away without any tinkering.

### Screenshots

After startup:

https://github.com/user-attachments/assets/28241f6e-ee99-4528-af37-a42d146cc468

After turning off and on:

https://github.com/user-attachments/assets/ca8fe227-373a-4c33-bff5-55c8a430a618

### Relevant log output
```console

```
### Additional context

I didn't find any upstream issue, so not sure where the bug comes from. `LANG` is set to `ja_JP.UTF-8`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.6, NixOS, 26.05 (Yarara), 26.05.20260306.aca4d95`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/3x925rhb3gjikmqkyqigjcdfqm1hsn6a-source`

### Notify maintainers

@org/matrix

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497594
