From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ahk_x11
Date: Wed, 29 Oct 2025 19:06:26 +0000
Message-ID: <456799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456799
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix build nixpkgs#ahk_x11`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310520474

### Relevant log output

```console
last 25 log lines:
       > warn - atspi_accessible_get_attributes - Unknown conversion to crystal for GHash
       > warn - atspi_document_get_attributes - Unknown conversion to crystal for GHash
       > warn - atspi_text_get_attribute_run - Unknown conversion to crystal for GHash
       > warn - atspi_text_get_attributes - Unknown conversion to crystal for GHash
       > warn - atspi_text_get_default_attributes - Unknown conversion to crystal for GHash
       > warn - g_hash_table_ref - Unknown conversion to crystal for GHash
       > info - Gio - No binding config found for GModule-2.0.
       > warn - g_cancellable_connect - Callback without user_data!
       > warn - Gio::ActionEntry padding field - Unknown conversion to crystal for fixed size array.
       > warn - Gio::DBusInterfaceVTable padding field - Unknown conversion to crystal for fixed size array.
       > warn - Gio::DBusSubtreeVTable padding field - Unknown conversion to crystal for fixed size array.
       > info - Gdk - No binding config found for cairo-1.0.
       > info - Gdk - No binding config found for GdkPixbuf-2.0.
       > warn - Gdk - WMDecoration::All (0x1) doesn't have all possible bits set (0x7f).
       > warn - Gdk - WMFunction::All (0x1) doesn't have all possible bits set (0x3f).
       > info - HarfBuzz - No binding config found for freetype2-2.0.
       > warn - HarfBuzz - Interface constant not supported.
       > warn - gdk_pixbuf_get_options - Unknown conversion to crystal for GHash
       > info - Gtk - No binding config found for Atk-1.0.
       > warn - Settings#color-hash - Unknown conversion to crystal for GHash
       > syntax error in './harf_buzz-0.0/harf_buzz.cr:7846:20': can't use variable name 'glyphs_before' inside assignment to variable 'glyphs_before'
       > fatal - Error formating generated files at '/build/source/lib/gi-crystal/src/auto'.
       > make[1]: *** [Makefile:63: lib/configured] Error 1
       > make[1]: Leaving directory '/build/source'
       > make: *** [Makefile:32: bin/ahk_x11] Error 2
```

### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.5, NixOS, 25.11 (Xantusia), 25.11.20251025.6a08e6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/nix/store/60s7z65sdmfnjmyfbkznhs12c7xcsqkn-plasma-workspace-6.5.0/etc/xdg/nix/nix.conf:/nix/store/w7ijd1nbilqf7818rwkdq4y2gdyx17ri-kglobalacceld-6.5.0/etc/xdg/nix/nix.conf:/nix/store/kkspq3hkpk1pma05268yxz5cpd00fvpr-baloo-6.19.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/nix/store/60s7z65sdmfnjmyfbkznhs12c7xcsqkn-plasma-workspace-6.5.0/etc/xdg/nix/nix.conf:/nix/store/w7ijd1nbilqf7818rwkdq4y2gdyx17ri-kglobalacceld-6.5.0/etc/xdg/nix/nix.conf:/nix/store/kkspq3hkpk1pma05268yxz5cpd00fvpr-baloo-6.19.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/sja6jggc51h6cgq6iqffrjykh2lx6hw1-lix-2.93.3/share`
 - nixpkgs: `/nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source`


### Notify maintainers

@UlyssesZh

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
GitHub: https://github.com/NixOS/nixpkgs/issues/456799
