From: "HayyaSylvy" <HayyaSylvy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/steam: Unstable Steam client fails to open store and community.
Date: Mon, 29 Jun 2026 00:08:34 +0000
Message-ID: <536484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536484
X-GitHub-Login: HayyaSylvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Steam web clients shows up error -130 on attempting to load any webpages on the app (store or community tabs) causing it to ac like it has no internet access and fails to download profile pics for the user or their friends yet it downloads apps normally and internet is normal on system. Steam logs offer no error whatsoever. I also attempted to remove firewall or any network related configurations, but nothing seemed to cause the bug to be solved. I even thought it might be related to https://github.com/ValveSoftware/steam-for-linux/issues/13339 this issue but its solution didn't work either.

### Steps to reproduce

1. Add programs.steam.enable = true; to system files.
2. Rebuild
3. Open Steam
4. Sees error

### Expected behaviour

Expected Steam to correctly have full access to internet in all of its windows and executed apps.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.1.1, NixOS, 26.11 (Zokor), 26.11.20260626.e73de5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/kfs4nfy1705ksbn0gv15ls921cc90h2z-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/536484
