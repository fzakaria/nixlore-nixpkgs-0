From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant: Warning about pip at startup
Date: Wed, 21 Jan 2026 08:38:15 +0000
Message-ID: <482215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482215
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When I set up home assistant, I got this warning in the logs after start:
`[homeassistant.bootstrap] Skipping pip installation of required modules. This may cause issues`
As far I see, HA ist started with the flag `--skip-pip`, so maybe this is ok, I'm unsure.
But I can't see ony option when I want to modify this (at least for test).
So far all seems to be good and running, so maybe we can safely ignore that warning.

### Steps to reproduce

Setup a minimal HA instance with the `services.home-assistant.config` attribute (maybe without also working)

### Expected behaviour

No warning

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I use `extraComponents` and `customComponents` so maybe this is the reason
Also thank you for maintenance this!

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.2-2-pve, NixOS, 26.05 (Yarara), 26.05.20251230.cad22e7`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos"`
 - nixpkgs: `not found`

### Notify maintainers

@dotlambda @fabaff @mweinelt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/482215
