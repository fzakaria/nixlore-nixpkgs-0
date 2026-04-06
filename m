From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gajim: no Jingle detected (no voip calls)
Date: Mon, 06 Apr 2026 18:43:35 +0000
Message-ID: <507343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507343
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Despite `enableJingle` argument being set to `true` in nixpkgs for gajim's derivation, it fails to produce a package that detects the dependency.
The logs reflect that, and there are no video options in the settings.

### Steps to reproduce

`nix-shell -p "gajim.override {enableJingle = true;}" --run "gajim --verbose" 2>&1 | head -n 50`

### Expected behaviour

voip dependencies are detected and functionality is engaged

### Screenshots

https://github.com/user-attachments/assets/41ab360d-0676-4f51-b54a-f78cf9ef8b9a

### Relevant log output
```console
Logger gajim level set to 10
Logger nbxmpp level set to 20
Logger omemo_dr level set to 10
Logger gajim level set to 10
Logger nbxmpp level set to 20
Logger omemo_dr level set to 10
2026-04-06 21:27:34 (I) gajim                    |          Gajim Version: 2.4.4
2026-04-06 21:27:34 (I) gajim                    |          FARSTREAM     False
2026-04-06 21:27:34 (I) gajim                    |          GST           True
2026-04-06 21:27:34 (I) gajim                    |          AV            False
2026-04-06 21:27:34 (I) gajim                    |          GEOCLUE       False
2026-04-06 21:27:34 (I) gajim                    |          UPNP          False
2026-04-06 21:27:34 (I) gajim                    |          GSOUND        True
2026-04-06 21:27:34 (I) gajim                    |          SPELLING      False
2026-04-06 21:27:34 (I) gajim                    |          IDLE          True
2026-04-06 21:27:34 (I) gajim                    |          SENTRY_SDK    False
2026-04-06 21:27:34 (I) gajim                    |          Used language: en_US
2026-04-06 21:27:34 (I) gajim.c.settings         |          Load app settings
2026-04-06 21:27:34 (I) gajim.c.settings         |          Load soundevents settings
2026-04-06 21:27:34 (I) gajim.c.settings         |          Load status_presets settings
2026-04-06 21:27:34 (I) gajim.c.settings         |          Load proxies settings
2026-04-06 21:27:34 (I) gajim.c.settings         |          Load plugins settings
2026-04-06 21:27:34 (I) gajim.c.settings         |          Load workspaces settings
2026-04-06 21:27:34 (I) gajim.c.settings         |          Load window_sizes settings
2026-04-06 21:27:34 (I) gajim.c.settings         |          Load account settings: disroot.org
2026-04-06 21:27:34 (I) gajim.c.settings         |          Load account settings: agvantibo.tech
2026-04-06 21:27:34 (I) gajim.c.settings         |          Commit
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.10-cachyos-lto, NixOS, 26.05 (Yarara), 26.05.20260324.46db2e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source`

### Notify maintainers

@7c6f434c @hlad @vbgl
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
GitHub: https://github.com/NixOS/nixpkgs/issues/507343
