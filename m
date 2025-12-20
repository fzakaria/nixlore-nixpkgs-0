From: "Aracnoss" <Aracnoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proton-ge-bin: not being added to Steam when used with programs.steam.extraCompatPackages
Date: Sat, 20 Dec 2025 16:34:36 +0000
Message-ID: <472746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472746
X-GitHub-Login: Aracnoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

It appears that this option, while appearing to be applied when running switch commands, is not actually updating, replacing, or adding, new proton versions to the steam compat tools list.

### Steps to reproduce

Unfortunately I'm unsure of what could have possibly caused this. I was seeing that proton-ge-bin was expected to be on 10-26, while my proton in Steam was 10-20 with no options listed for any other proton-ge version.

### Expected behaviour

When proton-ge-bin updates, and is linked to programs.steam.extraCompatPackages, there should be new proton-ge version existing in the steam compat list

### Screenshots

I manually updated my system to the latest package using a temporary install of proton-qt, so I can't show any screenshots of this issue unfortunately.

### Relevant log output

```console

```

### Additional context

If there are any relevant logs to add, please let me know and I'll find them.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.11-xanmod1, NixOS, 26.05 (Yarara), 26.05.20251211.2fbfb1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/3x4zykgw2993df9a4l3dqcl7la79f4hf-source`

### Notify maintainers

@Gliczy 
@NotAShelf 
@Scrumplex 
@Shawn8901 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/472746
