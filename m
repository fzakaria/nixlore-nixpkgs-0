From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gexiv2*: add explicit version suffix to attr, enable structuredAttrs and strictDeps
Date: Thu, 10 Sep 2026 01:12:17 +0000
Message-ID: <559679.c5611157380@nixpkgs.nixlore.dev>
In-Reply-To: <559679@nixpkgs.nixlore.dev>
References: <559679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559679#issuecomment-5611157380
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · f5c2d5178bf1da9db03eebbb2d23d82dd34e9f53 → b05af18973e604439a3a7dabc0dfe4a261f2d478

Expand this for a reproducible command.
```sh
npb --base f5c2d5178bf1da9db03eebbb2d23d82dd34e9f53 --head f27873c5cf52d10e829cc8218da5015006d8767c --patch f27873c5cf52d10e829cc8218da5015006d8767c...b05af18973e604439a3a7dabc0dfe4a261f2d478 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ➖ · 1 package
- `gexiv2`

✅ → ✅ · 41 packages (37 unique)
- `entangle`
- `gegl`
- `gimp-with-plugins`
- `gimp2-with-plugins`
- `gimp2Plugins.bimp`
- `gimp2Plugins.farbfeld`
- `gimp2Plugins.fourier`
- `gimp2Plugins.gimplensfun`
- `gimp2Plugins.gmic`
- `gimp2Plugins.lightning`
- `gimp2Plugins.lqrPlugin`
- `gimp2Plugins.texturize`
- `gimp2Plugins.waveletSharpen`
- `gimp2` = `gimp2Plugins.gimp`
- `gimpPlugins.gmic` = `gimp2Plugins.gmic.tests.gimp-plugin`
- `gimpPlugins.lightning`
- `gimpPlugins.resynthesizer`
- `gimp` = `gegl.tests.gimp` = `gimpPlugins.gimp`
- `gramps`
- `pantheon.elementary-greeter`
- `pantheon.elementary-onboarding`
- `pantheon.elementary-settings-daemon`
- `pantheon.switchboard-plug-about`
- `pantheon.switchboard-plug-keyboard`
- `pantheon.switchboard-plug-pantheon-shell`
- `pantheon.switchboard-plug-power`
- `pantheon.switchboard-plug-security-privacy`
- `pantheon.switchboard-with-plugs`
- `pantheon.wingpanel-applications-menu`
- `pantheon.wingpanel-indicator-power`
- `pantheon.wingpanel-quick-settings`
- `pantheon.wingpanel-with-indicators`
- `rapid-photo-downloader`
- `tuba`
- `variety`
- `viking`
- `xapp-thumbnailers`

➖ → ✅ · 1 package
- `gexiv2_0_10`

### `aarch64-linux`

✅ → ➖ · 1 package
- `gexiv2`

✅ → ✅ · 41 packages (37 unique)
- `entangle`
- `gegl`
- `gimp-with-plugins`
- `gimp2-with-plugins`
- `gimp2Plugins.bimp`
- `gimp2Plugins.farbfeld`
- `gimp2Plugins.fourier`
- `gimp2Plugins.gimplensfun`
- `gimp2Plugins.gmic`
- `gimp2Plugins.lightning`
- `gimp2Plugins.lqrPlugin`
- `gimp2Plugins.texturize`
- `gimp2Plugins.waveletSharpen`
- `gimp2` = `gimp2Plugins.gimp`
- `gimpPlugins.gmic` = `gimp2Plugins.gmic.tests.gimp-plugin`
- `gimpPlugins.lightning`
- `gimpPlugins.resynthesizer`
- `gimp` = `gegl.tests.gimp` = `gimpPlugins.gimp`
- `gramps`
- `pantheon.elementary-greeter`
- `pantheon.elementary-onboarding`
- `pantheon.elementary-settings-daemon`
- `pantheon.switchboard-plug-about`
- `pantheon.switchboard-plug-keyboard`
- `pantheon.switchboard-plug-pantheon-shell`
- `pantheon.switchboard-plug-power`
- `pantheon.switchboard-plug-security-privacy`
- `pantheon.switchboard-with-plugs`
- `pantheon.wingpanel-applications-menu`
- `pantheon.wingpanel-indicator-power`
- `pantheon.wingpanel-quick-settings`
- `pantheon.wingpanel-with-indicators`
- `rapid-photo-downloader`
- `tuba`
- `variety`
- `viking`
- `xapp-thumbnailers`

➖ → ✅ · 1 package
- `gexiv2_0_10`

### `aarch64-darwin`

✅ → ➖ · 1 package
- `gexiv2`

✅ → ✅ · 15 packages (14 unique)
- `gegl`
- `gimp2-with-plugins`
- `gimp2Plugins.bimp`
- `gimp2Plugins.farbfeld`
- `gimp2Plugins.fourier`
- `gimp2Plugins.gimplensfun`
- `gimp2Plugins.gmic`
- `gimp2Plugins.lightning`
- `gimp2Plugins.lqrPlugin`
- `gimp2Plugins.texturize`
- `gimp2Plugins.waveletSharpen`
- `gimp2` = `gimp2Plugins.gimp`
- `gramps`
- `viking`

➖ → ✅ · 1 package
- `gexiv2_0_10`
