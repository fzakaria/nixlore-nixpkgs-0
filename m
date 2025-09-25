From: "masrlinu" <masrlinu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apx: fails to start, "One or more core components are not available."
Date: Thu, 25 Sep 2025 00:42:58 +0000
Message-ID: <445912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445912
X-GitHub-Login: masrlinu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The program apx doesn't start.

### Steps to reproduce

If I start
`nix-shell -p apx`
and start the program:
`apx`
I get this error:

> One or more core components are not available. 
> Please refer to our documentation at https://documentation.vanillaos.org/
> ERROR: Unable to find apx configuration files

If I start
`nix-shell -p apx podman`
and start
`apx subsystems new`
I get the error:
>   ERROR   A stack is needed to create a subsystem. Create a new one with 'apx stacks new' or contact the system administrator.
If I want to create a stack with
`apx stacks new`
I am not able to finish the creation, because it couldn't find a packet manager.

### Expected behaviour

The program should start and the default configs for the stacks and packet managers should be available

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.48, NixOS, 25.05 (Warbler), 25.05.810308.d1d883129b19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/010n2nhjd2br6620k1pc6dwva05hdzzz-nixos-25.05/nixos`
```

### Notify maintainers

@dit7ya @chewblacka 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445912
