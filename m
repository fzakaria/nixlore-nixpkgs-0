From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azahar: support org.gtk.Settings.FileChooser
Date: Mon, 12 Jan 2026 16:20:44 +0000
Message-ID: <478648.c3739389385@nixpkgs.nixlore.dev>
In-Reply-To: <478648@nixpkgs.nixlore.dev>
References: <478648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478648#issuecomment-3739389385
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478648`
Commit: `2dadf947f6769ea2bc491896975253258afb6faf`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- azahar

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- azahar

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- azahar

---

Error logs: `aarch64-darwin`

azahar
<pre>
    Qt6::GuiPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (1.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    QT_OPTIONAL_TOOLS_PATH

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>
```bash
hydra-check azahar --channel master --arch aarch64-darwin
Build Status for azahar.aarch64-darwin on jobset nixpkgs/unstable
https://hydra.nixos.org/job/nixpkgs/unstable/azahar.aarch64-darwin
✖ (Failed)     azahar-2123.4.1  2026-01-11  https://hydra.nixos.org/build/318783861
✖ (Failed)     azahar-2123.3    2026-01-08  https://hydra.nixos.org/build/318492532
⏹ (Cancelled)  azahar-2123.3    2026-01-08  https://hydra.nixos.org/build/318432758
✖ (Failed)     azahar-2123.3    2025-12-31  https://hydra.nixos.org/build/317972456
✖ (Failed)     azahar-2123.3    2025-12-11  https://hydra.nixos.org/build/316128571
✖ (Failed)     azahar-2123.3    2025-11-24  https://hydra.nixos.org/build/314310972
✖ (Failed)     azahar-2123.3    2025-11-14  https://hydra.nixos.org/build/313300804
✖ (Failed)     azahar-2123.3    2025-10-28  https://hydra.nixos.org/build/311371172
✖ (Failed)     azahar-2123.3    2025-10-28  https://hydra.nixos.org/build/311319345
⏹ (Cancelled)  azahar-2123.3    2025-10-27  https://hydra.nixos.org/build/311314794
```
