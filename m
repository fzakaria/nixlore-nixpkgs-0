From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lilypond{,-unstable}: fails to find essential fonts
Date: Wed, 31 Dec 2025 09:22:06 +0000
Message-ID: <475517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475517
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Basic music cannot be typeset due to missing glyphs

### Steps to reproduce

1. Create `test.ly` with the following:
    ```ly
    \language "english"
    \version "2.25.29"
    
    
    {
      \time 4/4
      \tempo "Andante" 4 = 60
      c'1
    }
    ```
2. Run `lilypond ./test.ly`

### Expected behaviour

Text is actually typeset properly

### Screenshots

https://github.com/user-attachments/assets/87644140-bcaa-420b-9781-be674448de46

### Relevant log output
```console
warning: no glyph for character 'd' (U+0064 LATIN SMALL LETTER D) in font `/nix/store/6s4bw0jhvzs67dfk5wmhbyakf9p60jcx-lilypond-2.25.29/share/lilypond/2.25.29/fonts/otf/emmentaler-11.otf'
warning: no glyph for character 'v' (U+0076 LATIN SMALL LETTER V) in font `/nix/store/6s4bw0jhvzs67dfk5wmhbyakf9p60jcx-lilypond-2.25.29/share/lilypond/2.25.29/fonts/otf/emmentaler-11.otf'
warning: no glyph for character 'L' (U+004C LATIN CAPITAL LETTER L) in font `/nix/store/6s4bw0jhvzs67dfk5wmhbyakf9p60jcx-lilypond-2.25.29/share/lilypond/2.25.29/fonts/otf/emmentaler-11.otf'
warning: no glyph for character 'i' (U+0069 LATIN SMALL LETTER I) in font `/nix/store/6s4bw0jhvzs67dfk5wmhbyakf9p60jcx-lilypond-2.25.29/share/lilypond/2.25.29/fonts/otf/emmentaler-11.otf'
warning: no glyph for character 'l' (U+006C LATIN SMALL LETTER L) in font `/nix/store/6s4bw0jhvzs67dfk5wmhbyakf9p60jcx-lilypond-2.25.29/share/lilypond/2.25.29/fonts/otf/emmentaler-11.otf'
warning: no glyph for character 'y' (U+0079 LATIN SMALL LETTER Y) in font `/nix/store/6s4bw0jhvzs67dfk5wmhbyakf9p60jcx-lilypond-2.25.29/share/lilypond/2.25.29/fonts/otf/emmentaler-11.otf'
warning: no glyph for character 'P' (U+0050 LATIN CAPITAL LETTER P) in font `/nix/store/6s4bw0jhvzs67dfk5wmhbyakf9p60jcx-lilypond-2.25.29/share/lilypond/2.25.29/fonts/otf/emmentaler-11.otf'
warning: no glyph for character 'o' (U+006F LATIN SMALL LETTER O) in font `/nix/store/6s4bw0jhvzs67dfk5wmhbyakf9p60jcx-lilypond-2.25.29/share/lilypond/2.25.29/fonts/otf/emmentaler-11.otf'
warning: no glyph for character 'd' (U+0064 LATIN SMALL LETTER D) in font `/nix/store/6s4bw0jhvzs67dfk5wmhbyakf9p60jcx-lilypond-2.25.29/share/lilypond/2.25.29/fonts/otf/emmentaler-11.otf'
warning: no glyph for character 'v' (U+0076 LATIN SMALL LETTER V) in font `/nix/store/6s4bw0jhvzs67dfk5wmhbyakf9p60jcx-lilypond-2.25.29/share/lilypond/2.25.29/fonts/otf/emmentaler-11.otf'
Fitting music on 1 page...
Drawing systems...
warning: no glyph for character 'L' (U+004C LATIN CAPITAL LETTER L) in font `/nix/store/6s4bw0jhvzs67dfk5wmhbyakf9p60jcx-lilypond-2.25.29/share/lilypond/2.25.29/fonts/otf/emmentaler-11.otf'
warning: no glyph for character 'i' (U+0069 LATIN SMALL LETTER I) in font `/nix/store/6s4bw0jhvzs67dfk5wmhbyakf9p60jcx-lilypond-2.25.29/share/lilypond/2.25.29/fonts/otf/emmentaler-11.otf'
warning: no glyph for character 'l' (U+006C LATIN SMALL LETTER L) in font `/nix/store/6s4bw0jhvzs67dfk5wmhbyakf9p60jcx-lilypond-2.25.29/share/lilypond/2.25.29/fonts/otf/emmentaler-11.otf'
warning: no glyph for character 'y' (U+0079 LATIN SMALL LETTER Y) in font `/nix/store/6s4bw0jhvzs67dfk5wmhbyakf9p60jcx-lilypond-2.25.29/share/lilypond/2.25.29/fonts/otf/emmentaler-11.otf'
warning: no glyph for character 'P' (U+0050 LATIN CAPITAL LETTER P) in font `/nix/store/6s4bw0jhvzs67dfk5wmhbyakf9p60jcx-lilypond-2.25.29/share/lilypond/2.25.29/fonts/otf/emmentaler-11.otf'
warning: no glyph for character 'o' (U+006F LATIN SMALL LETTER O) in font `/nix/store/6s4bw0jhvzs67dfk5wmhbyakf9p60jcx-lilypond-2.25.29/share/lilypond/2.25.29/fonts/otf/emmentaler-11.otf'
warning: no glyph for character 'd' (U+0064 LATIN SMALL LETTER D) in font `/nix/store/6s4bw0jhvzs67dfk5wmhbyakf9p60jcx-lilypond-2.25.29/share/lilypond/2.25.29/fonts/otf/emmentaler-11.otf'
warning: no glyph for character 'v' (U+0076 LATIN SMALL LETTER V) in font `/nix/store/6s4bw0jhvzs67dfk5wmhbyakf9p60jcx-lilypond-2.25.29/share/lilypond/2.25.29/fonts/otf/emmentaler-11.otf'
Converting to `test.pdf'...
Success: compilation successfully completed
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `lix (Lix, lix Lix) lix 2.94.0
System type: aarch64-darwin

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@MarcWeber @yurrriq

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475517
