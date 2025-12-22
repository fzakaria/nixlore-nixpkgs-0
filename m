From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/services/display-managers/gdm.nix: gdm sometimes returns to login after successful password
Date: Mon, 22 Dec 2025 05:18:24 +0000
Message-ID: <473175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473175
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

After successfully inputting my password or fingerprint, GDM resets to the starting page to select a user. See [this video](https://photos.app.goo.gl/5EPsxicKKb3VHtyM6) for example.

I have only had this issue for the past day or two after a `nixos-rebuild switch`. The `switch` was after a simple `nix-channel --update`. Before that I have not experienced issues like this.

NixOS config is available here: https://gist.github.com/samuela/acdd2915fdcf5a919b58595bb757cff3

### Steps to reproduce

I find that this happens after suspending or hibernating. It doesn't seem to be 100% of the time. I have not yet figured out how to reproduce it deterministically.

### Expected behaviour

When waking from suspend or hibernation I would expect physlock to be used instead of GDM, per my nixos config.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.61, NixOS, 25.11 (Xantusia), 25.11.1335.09eb77e94fa2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/j4hbw1ws742nmsfhbd9r22k1qgivk7hc-nixos-25.11/nixos`


### Notify maintainers

@NixOS/gnome 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/473175
