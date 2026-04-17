From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayle: init at 0.2.1
Date: Fri, 17 Apr 2026 13:00:47 +0000
Message-ID: <503416.c4268189283@nixpkgs.nixlore.dev>
In-Reply-To: <503416@nixpkgs.nixlore.dev>
References: <503416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503416#issuecomment-4268189283
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Changelog](https://github.com/wayle-rs/wayle/releases/tag/v0.2.1):

### Settings
- Font picker no longer freezes with many fonts installed (and moved to dropdown instead of font dialog)
- Re-entering a setting's config/default value no longer re-notifies watchers
- `u64` spin buttons no longer truncate values above 1M
- Wallpaper fit-mode dropdown warns instead of silently disabling
- Units that would be ambiguous are now labeled in the settings dialog

### Shell
- Calendar, network, and other bar icons now take theme color
- World clock now emits proper warnings on incorrect format template

### Icons
- User icons now override packaged ones (search order fixed)
- 19 icons reconverted to proper GTK symbolic format

### Packaging
- Added new `pixman` dependency
- Sorted all lists alphabetically

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 503416`
Commit: `33e4ac8d0633d7f881fccaf77346bb13cf80598c`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wayle

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wayle
