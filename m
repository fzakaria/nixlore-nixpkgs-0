From: "senorsmile" <senorsmile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sway: coredump starting around mid Sept 2025
Date: Mon, 06 Oct 2025 16:54:30 +0000
Message-ID: <449198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449198
X-GitHub-Login: senorsmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Sway is randomly crashing.  In journalctl I see a coredump from the sway process when this happens.  If I leave my system alone after logging in, not opening any windows, or if I open windows, I don't interact with them, things seem okay.  Crashes only seem to happen when I'm interacting with the environment. 

### Steps to reproduce

I updated my system to the commit on stable 25.05 with hash d2ed99647a4b195f0bcc440f76edfa10aeb3b743, dated Sep 18, 2025 10:34am PDT.  This is when the crashes started.  Typically, it crashes within a few minutes of logging in.  

I reverted to my previous system state, which is on stable 25.05 with hash 7c815e513adbf03c9098b2bd230c1e0525c8a7f9, dated Sep 1, 2025 12:14pm.  No crashes for several days. 

I upgraded to the commit on stable 25.05 with hash 25e53aa156d47bad5082ff7618f5feb1f5e02d01, dated Sep 25, 2025 2:06am PDT.  I didn't get a crash for a couple of days, but eventually it also crashed.  Once it crashed, I started seeing regular crashes (every few minutes). 

I will update to the most recent version of stable to see results. 

### Expected behaviour

No crashing

### Screenshots

_No response_

### Relevant log output

```console
Process 32682 (sway) of user 1000 dumped core.
                                                             
                                                             Module /nix/store/aj8j86m472vmsdg80pykc1288s4pa9wk-sway-unwrapped-1.10.1/bin/sway without build-id.
```

### Additional context

I am running on a Framework 13 AMD.  nixos-hardware profile is loaded.  

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.8, NixOS, 25.05 (Warbler), 25.05.20250925.25e53aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/9s0acpqdhyymaabckndj4xnipymvkcjh-vsa2x9ddj2gw260mj0v2ww4iwfny17vf-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/449198
