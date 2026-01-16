From: "landure" <landure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hunspellDicts.fr *: fr dictionnaries use outdated version (defunct download domain)
Date: Fri, 16 Jan 2026 09:16:59 +0000
Message-ID: <480639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480639
X-GitHub-Login: landure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

hunspellDicts tries to downloads french dictionaries from `dicollecte.org` witch is a defunct domain, replaced by a SEO spam. It redirect any URL coming form `dicollecte.org` to a bogus HTML page. The downloads links works but doesn't contains the expected dictionaries.

It's stuck at version 5.3.

Debian packages uses Grammalecte <https://grammalecte.net/> as dictionaries source, see <https://salsa.debian.org/debian/hunspell-fr>.

v7.7 hunspell fr dictionaries are available as a Zip on Grammalecte homepage: <https://www.grammalecte.net/dic/hunspell-french-dictionaries-v7.7.zip>

### Steps to reproduce

Visit <http://www.dicollecte.org/download/fr/hunspell-french-dictionaries-v5.3.zip>, be redirected to <https://topspahotel.com/fr/dicollecte/>.

### Expected behaviour

hunspell/dictionaries.nix fetches french dictionnaries from https://www.grammalecte.net

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.0-44-generic, Ubuntu, 24.04.3 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixpkgs-24.11"`
 - nixpkgs: `/nix/store/jfmah08yi9y8m4g3qs0lbw2ybkx9g7r7-nixpkgs/nixpkgs`

### Notify maintainers

@k0001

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
GitHub: https://github.com/NixOS/nixpkgs/issues/480639
