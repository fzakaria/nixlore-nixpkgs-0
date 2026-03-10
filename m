From: "rxvncc" <rxvncc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: antigravity: orphaned processes persist after application exit
Date: Tue, 10 Mar 2026 17:55:18 +0000
Message-ID: <498598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498598
X-GitHub-Login: rxvncc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

when i open antigravity each time it increases ram usage then i checked with pgrep and saw even though i was closing the application, it didn't kill all of it's processes.

### Steps to reproduce

open and close antigravity a few times

### Expected behaviour

it should kill all the unused processes on exit

### Screenshots

_No response_

### Relevant log output

```console
[qp@db:~]$ pgrep -x antigravity
3060
3065
3066
3068
3100
3109
3157
3183
3350
3378
7037
7041
7042
7044
7076
7085
7132
7163
7238
7311
9098
9101
9102
9104
9135
9143
9192
9222
9276
9385
9494
9497
9498
9500
9532
9540
9587
9620
9684
```

### Additional context

i am using bspwm and rofi

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.75, NixOS, 25.11 (Xantusia), 25.11.20260306.71caefc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/arylzmnn080w2i8hi0x45pgkd3mmp53r-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/498598
