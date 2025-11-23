From: "ikrsx" <ikrsx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: function 'anonymous lambda' called with unexpected argument 'minimal'
Date: Sun, 23 Nov 2025 08:38:45 +0000
Message-ID: <464204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464204
X-GitHub-Login: ikrsx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Relevant log output

```console
error:
       … from call site
         at /nix/store/bs2hhwhg1iy1xabi060qxb8mprg9ff03-source/lib/default.nix:14:5:
           13|     }:
           14|     import ../modules {
             |     ^
           15|       inherit

       error: function 'anonymous lambda' called with unexpected argument 'minimal'
       at /nix/store/bs2hhwhg1iy1xabi060qxb8mprg9ff03-source/modules/default.nix:1:1:
            1| {
             | ^
            2|   configuration,
```

### Additional context

I just updated my flake.lock file the, however while running the home manager switch command i got a build error due to which I'm unable to update my home manager. As far as nixos-rebuild command concerned I got no error everything just worked as expected, the only issue I am facing is by executing home-manager switch command (along with flake)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11.20251120.a8d610a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/hhyjq4dr4w4dwssm8vzq4cfjzxixhanp-source`

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/464204
