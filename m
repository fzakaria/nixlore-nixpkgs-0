From: "myaaaaaaaaa" <myaaaaaaaaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gemini-cli-bin: include node-pty
Date: Wed, 25 Feb 2026 19:53:43 +0000
Message-ID: <494135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494135
X-GitHub-Login: myaaaaaaaaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Interactive shell commands do not work, likely because it requires `node-pty`

### Steps to reproduce

Run `gemini` and execute `top`:
```sh
!top
Command exited with code 1.
top: failed tty get
```

### Expected behaviour

See https://developers.googleblog.com/say-hello-to-a-new-level-of-interactivity-in-gemini-cli/

### Additional context

`node-pty` is not bundled with `gemini.js`, presumably because it requires building C code:

https://github.com/google-gemini/gemini-cli/blob/fb0c7d268ffe7cb56ad045a571124f96da38ec23/esbuild.config.js#L57-L76

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.99-09000-gd3ae1caecf39, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.30.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/5xgk3f6y9b8nlq99v3p18yfs11xjjjq6-nixpkgs/nixpkgs`


### Notify maintainers

@ljxfstorm 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/494135
