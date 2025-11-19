From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: citrix_workspace 25.05.0.44
Date: Wed, 19 Nov 2025 15:36:59 +0000
Message-ID: <463214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463214
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. download and nix-prefetch-url file://$PWD/linuxx64-25.05.0.44.tar.gz
2. nixos-rebuild switch --upgrade


### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
auto-patchelf: 17 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libwebkit2gtk-4.0.so.37 wanted by /nix/store/hg8lpjf96vpdbr5c26qbqmb9whz0pjgg-citrix-workspace-25.05.0.44/opt/citrix-icaclient/.selfservice-wrapped
error: auto-patchelf could not satisfy dependency libwebkit2gtk-4.0.so.37 wanted by /nix/store/hg8lpjf96vpdbr5c26qbqmb9whz0pjgg-citrix-workspace-25.05.0.44/opt/citrix-icaclient/lib/UIDialogLibWebKit3.so
error: auto-patchelf could not satisfy dependency libwebkit2gtk-4.0.so.37 wanted by /nix/store/hg8lpjf96vpdbr5c26qbqmb9whz0pjgg-citrix-workspace-25.05.0.44/opt/citrix-icaclient/util/webcontainer
error: auto-patchelf could not satisfy dependency libwebkit2gtk-4.0.so.37 wanted by /nix/store/hg8lpjf96vpdbr5c26qbqmb9whz0pjgg-citrix-workspace-25.05.0.44/opt/citrix-icaclient/lib/UIDialogLibWebKit3_ext/UIDialogLibWebKit3_ext.so
error: auto-patchelf could not satisfy dependency libjavascriptcoregtk-4.0.so.18 wanted by /nix/store/hg8lpjf96vpdbr5c26qbqmb9whz0pjgg-citrix-workspace-25.05.0.44/opt/citrix-icaclient/lib/UIDialogLibWebKit3_ext/UIDialogLibWebKit3_ext.so
error: auto-patchelf could not satisfy dependency libwebkit2gtk-4.0.so.37 wanted by /nix/store/hg8lpjf96vpdbr5c26qbqmb9whz0pjgg-citrix-workspace-25.05.0.44/opt/citrix-icaclient/lib/Auth_ext/libAuthExtension.so
error: auto-patchelf could not satisfy dependency libjavascriptcoregtk-4.0.so.18 wanted by /nix/store/hg8lpjf96vpdbr5c26qbqmb9whz0pjgg-citrix-workspace-25.05.0.44/opt/citrix-icaclient/lib/Auth_ext/libAuthExtension.so
error: auto-patchelf could not satisfy dependency libwebkit2gtk-4.0.so.37 wanted by /nix/store/hg8lpjf96vpdbr5c26qbqmb9whz0pjgg-citrix-workspace-25.05.0.44/opt/citrix-icaclient/lib/WebView_ext/libextension.so
error: auto-patchelf could not satisfy dependency libjavascriptcoregtk-4.0.so.18 wanted by /nix/store/hg8lpjf96vpdbr5c26qbqmb9whz0pjgg-citrix-workspace-25.05.0.44/opt/citrix-icaclient/lib/WebView_ext/libextension.so
error: auto-patchelf could not satisfy dependency libwebkit2gtk-4.0.so.37 wanted by /nix/store/hg8lpjf96vpdbr5c26qbqmb9whz0pjgg-citrix-workspace-25.05.0.44/opt/citrix-icaclient/lib/AML_ext/libAMLExtension.so
error: auto-patchelf could not satisfy dependency libjavascriptcoregtk-4.0.so.18 wanted by /nix/store/hg8lpjf96vpdbr5c26qbqmb9whz0pjgg-citrix-workspace-25.05.0.44/opt/citrix-icaclient/lib/AML_ext/libAMLExtension.so
error: auto-patchelf could not satisfy dependency libwebkit2gtk-4.0.so.37 wanted by /nix/store/hg8lpjf96vpdbr5c26qbqmb9whz0pjgg-citrix-workspace-25.05.0.44/opt/citrix-icaclient/lib/CustomPortal_ext/libCustomPortalExtension.so
error: auto-patchelf could not satisfy dependency libjavascriptcoregtk-4.0.so.18 wanted by /nix/store/hg8lpjf96vpdbr5c26qbqmb9whz0pjgg-citrix-workspace-25.05.0.44/opt/citrix-icaclient/lib/CustomPortal_ext/libCustomPortalExtension.so
error: auto-patchelf could not satisfy dependency libwebkit2gtk-4.0.so.37 wanted by /nix/store/hg8lpjf96vpdbr5c26qbqmb9whz0pjgg-citrix-workspace-25.05.0.44/opt/citrix-icaclient/lib/CLSync_ext/libCLSyncExtension.so
error: auto-patchelf could not satisfy dependency libjavascriptcoregtk-4.0.so.18 wanted by /nix/store/hg8lpjf96vpdbr5c26qbqmb9whz0pjgg-citrix-workspace-25.05.0.44/opt/citrix-icaclient/lib/CLSync_ext/libCLSyncExtension.so
error: auto-patchelf could not satisfy dependency libwebkit2gtk-4.0.so.37 wanted by /nix/store/hg8lpjf96vpdbr5c26qbqmb9whz0pjgg-citrix-workspace-25.05.0.44/opt/citrix-icaclient/lib/AccountConfig_ext/libAccountConfigExtension.so
error: auto-patchelf could not satisfy dependency libjavascriptcoregtk-4.0.so.18 wanted by /nix/store/hg8lpjf96vpdbr5c26qbqmb9whz0pjgg-citrix-workspace-25.05.0.44/opt/citrix-icaclient/lib/AccountConfig_ext/libAccountConfigExtension.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11.20251119.1786e50`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/dclif0rka2djr3f2m6l5qpakplfp96pc-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/463214
