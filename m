From: "JaxTheWolf" <JaxTheWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openrgb-with-plugins: plugins fail to load
Date: Sun, 20 Sep 2026 10:30:12 +0000
Message-ID: <565198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565198
X-GitHub-Login: JaxTheWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

After a recent update, OpenRGB refuses to load the included plugins
(working nixpkgs commit: 8ce4ef6cb6f871616146b9fe26d2a5ae594e94fe, broken on: 20b1ddd1aa5ace70c9468305030aa4f9ef79671b)

### Steps to reproduce

1. Launch openrgb
2. Navigate to settings => plugins
3. plugins list is empty

### Expected behaviour

Plugins should load and be shown in the plugin list

### Screenshots

_No response_

### Relevant log output

```console
[4340      ][Warning][PluginManager] Plugin /nix/store/j6z0nk9c2qvvdprq70bd4f40dnyflkp7-openrgb-with-plugins-1.0/lib/openrgb/plugins/libOpenRGBEffectsPlugin.so does not have a MetaData field, skipping.
[4340      ][Warning][PluginManager] Plugin /nix/store/j6z0nk9c2qvvdprq70bd4f40dnyflkp7-openrgb-with-plugins-1.0/lib/openrgb/plugins/libOpenRGBHardwareSyncPlugin.so does not have a MetaData field, skipping.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.6-xanmod1, NixOS, 26.11 (Zokor), 26.11.20260919.20b1ddd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/hqplg5bh73ijq5g6xpwsxsgvz4fj6v2r-source`


### Notify maintainers

@JohnRTitor 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/565198
