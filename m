From: "iamlyth" <iamlyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vlc: bluraylib changes break aacs
Date: Thu, 19 Feb 2026 06:25:07 +0000
Message-ID: <491989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491989
X-GitHub-Login: iamlyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Hi sorry to call this out: 
[This recent pull request](https://github.com/nixos/nixpkgs/pull/370686) unfortunately doesn't make any links to libaacs. It does install it but I have to set LD_LIBRARY_PATH to the path of the installed libaacs to make it work.

I made a carve out in my flake to retrieve the 25.11 stable version and I used the overrides described in [This specific thread](https://github.com/NixOS/nixpkgs/issues/75646#issuecomment-2181149542) which I recently commented in looking for help.

Edit: I misattributed the wrong pull request. I edited the link to the appropriate pull request where libbluray stops working for me



### Steps to reproduce

Install vlc using the unstable branch.

Doing the overrides described [here](https://github.com/NixOS/nixpkgs/issues/75646#issuecomment-2181149542) will not resolve this issue either.

### Expected behaviour

I expect VLC to be using libaacs.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20260102.16c7794`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/a47in4d39ig0vxdv8p3lsxbllpl1vvny-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/491989
