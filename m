From: "definfo" <definfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/virtualisation: missing zsh/fish completion for `docker <command>` when `virtualisation.podman.dockerCompat = true`
Date: Sat, 13 Sep 2025 14:50:40 +0000
Message-ID: <442641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442641
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Docker alias provided by `virtualisation.podman.dockerCompat = enable` cannot trigger zsh/fish completions : `podman <TAB>` will suggest completion for docker/podman sub-command, yet `docker <TAB>` won't.

### Steps to reproduce

Enable the following NixOS configuration:
```nix
{
  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
  };
}
```
And type `docker ` in zsh/fish, then press `<TAB>` to check for completion.

### Expected behaviour

No completion for sub-command

### Screenshots

https://github.com/user-attachments/assets/38985e80-9344-4bee-a946-3e84cf9ec0e6

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4-xanmod1, NixOS, 25.11 (Xantusia), 25.11.20250910.ab0f360`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.11.2) 2.31.1`
 - nixpkgs: `/nix/store/6wpzhvnb026lab4b2pzph2qlql4zwasa-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/442641
