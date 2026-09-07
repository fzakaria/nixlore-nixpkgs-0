From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tomlplusplus: only run checks on GNU platforms
Date: Mon, 07 Sep 2026 04:29:49 +0000
Message-ID: <556833.c5565044527@nixpkgs.nixlore.dev>
In-Reply-To: <556833@nixpkgs.nixlore.dev>
References: <556833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556833#issuecomment-5565044527
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · 590d72952b052366ecf4060c8bf711d7f2b0d249 → ee4d864e38ca534caec26e27e7dba0784aa947ab

Expand this for a reproducible command.
```sh
npb --base 590d72952b052366ecf4060c8bf711d7f2b0d249 --head ca3bd05783881d8351562b17e105eeeda6d22f4d --patch ca3bd05783881d8351562b17e105eeeda6d22f4d...ee4d864e38ca534caec26e27e7dba0784aa947ab -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 4 packages
- `hyprlandPlugins.hyprgrass`
- `hyprlandPlugins.hyprspace`
- `hyprlandPlugins.hyprsplit`
- `hyprlandPlugins.imgborders`

✅ → ✅ · 35 packages
- `buildbox`
- `buildstream`
- `caelestia-shell`
- `goldendict-ng`
- `grimblast`
- `hdrop`
- `hyprcursor`
- `hyprlandPlugins.borders-plus-plus`
- `hyprlandPlugins.csgo-vulkan-fix`
- `hyprlandPlugins.hy3`
- `hyprlandPlugins.hypr-darkwindow`
- `hyprlandPlugins.hypr-dynamic-cursors`
- `hyprlandPlugins.hyprbars`
- `hyprlandPlugins.hyprfocus`
- `hyprland`
- `hyprmoncfg`
- `hyprshade`
- `hyprshell`
- `hyprshot`
- `in-formant`
- `noctalia-greeter`
- `noctalia`
- `nwg-panel`
- `prismlauncher-unwrapped`
- `prismlauncher`
- `slang-server`
- `spaghettikart`
- `tomlplusplus.tests.pkg-config`
- `tomlplusplus`
- `umbriel`
- `vacask`
- `vimPlugins.slang-server-nvim`
- `xdg-desktop-portal-hyprland`
- `xdg-desktop-portal-umbriel`
- `xemu`

### `aarch64-linux`

✅ → ❌ · 1 package
- `noctalia`

❌ → ❌ · 4 packages
- `hyprlandPlugins.hyprgrass`
- `hyprlandPlugins.hyprspace`
- `hyprlandPlugins.hyprsplit`
- `hyprlandPlugins.imgborders`

✅ → ✅ · 32 packages
- `buildbox`
- `buildstream`
- `caelestia-shell`
- `goldendict-ng`
- `grimblast`
- `hdrop`
- `hyprcursor`
- `hyprlandPlugins.borders-plus-plus`
- `hyprlandPlugins.csgo-vulkan-fix`
- `hyprlandPlugins.hy3`
- `hyprlandPlugins.hypr-darkwindow`
- `hyprlandPlugins.hypr-dynamic-cursors`
- `hyprlandPlugins.hyprbars`
- `hyprlandPlugins.hyprfocus`
- `hyprland`
- `hyprmoncfg`
- `hyprshade`
- `hyprshell`
- `hyprshot`
- `noctalia-greeter`
- `nwg-panel`
- `prismlauncher-unwrapped`
- `prismlauncher`
- `slang-server`
- `tomlplusplus.tests.pkg-config`
- `tomlplusplus`
- `umbriel`
- `vacask`
- `vimPlugins.slang-server-nvim`
- `xdg-desktop-portal-hyprland`
- `xdg-desktop-portal-umbriel`
- `xemu`

### `aarch64-darwin`

✅ → ✅ · 7 packages
- `prismlauncher-unwrapped`
- `prismlauncher`
- `slang-server`
- `tomlplusplus.tests.pkg-config`
- `tomlplusplus`
- `vimPlugins.slang-server-nvim`
- `xemu`
