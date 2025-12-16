From: "tecosaur" <tecosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: slimserver: Missing build dep: `HTMLFormatter`
Date: Tue, 16 Dec 2025 16:00:30 +0000
Message-ID: <471395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471395
X-GitHub-Login: tecosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Checking the service logs, I see a Perl warning about missing `HTML/Formatter`.

### Steps to reproduce

Run/enable the `slimserver` service.

### Expected behaviour

HTMLFormatter should be included as a build dep

### Screenshots

_No response_

### Relevant log output

```console
Dec 16 15:52:02 mymachine slimserver[340606]: [25-12-16 15:52:02.6657] Slim::bootstrap::tryModuleLoad (291) Warning: Module [Plugins::MusicArtistInfo::Plugin] failed to load:
Dec 16 15:52:07 mymachine slimserver[340606]: Can't locate HTML/Formatter.pm in @INC (you may need to install the HTML::Formatter module) (@INC entries checked: ...)
```

### Additional context

https://github.com/NixOS/nixpkgs/blob/0289b3d08edc1f8947b069ca4eac8ad56081644f/pkgs/by-name/sl/slimserver/package.nix#L87-L90

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `/nix/store/3x4zykgw2993df9a4l3dqcl7la79f4hf-source`

### Notify maintainers

@adamcstephens @jecaro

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
GitHub: https://github.com/NixOS/nixpkgs/issues/471395
