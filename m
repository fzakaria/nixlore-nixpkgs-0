From: "b-m-f" <b-m-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gotools: collision with gopls with modernize
Date: Mon, 13 Apr 2026 07:44:40 +0000
Message-ID: <509480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509480
X-GitHub-Login: b-m-f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

modernize is present in both packages and that leads to a collision? 

### Steps to reproduce

{
   home.packages = [
     pkgs.go
     pkgs.gopls
     pkgs.gotools
   ];
 }


### Expected behaviour

Should be possible to install them alongside each other.

### Screenshots

_No response_

### Relevant log output

```console

 > pkgs.buildEnv error: two given paths contain a conflicting subpath:
       >   `/nix/store/nlj0829rrklpg0663pspi32bgvg53jmw-gotools-0.44.0/bin/modernize' and
       >   `/nix/store/5jmh0ngjcid1ppagdd4wb27c4jnl6bys-gopls-0.21.1/bin/modernize'


```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.8.2) 2.30.1`
 - nixpkgs: `/nix/store/rnl26cvpvysyz45r042rrypqm5v2gj3f-source`


### Notify maintainers

@mic92
@rski
@SuperSandro2000
@zimbatm
@SuperSandro2000
@techknowlogick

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
GitHub: https://github.com/NixOS/nixpkgs/issues/509480
