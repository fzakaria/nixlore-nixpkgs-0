From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babl: 0.1.124 -> 0.1.126
Date: Tue, 26 May 2026 00:58:51 +0000
Message-ID: <524153.c4538636604@nixpkgs.nixlore.dev>
In-Reply-To: <524153@nixpkgs.nixlore.dev>
References: <524153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524153#issuecomment-4538636604
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 524153`
Commit: `a9e17f968bf5b35df5016716d270f8192a0378b3`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- toppler

  :white_check_mark: 21 packages built:

- babl
- ctx
- gegl
- gimp (gimpPlugins.gimp)
- gimp-with-plugins
- gimp2 (gimp2Plugins.gimp)
- gimp2-with-plugins
- gimp2Plugins.bimp
- gimp2Plugins.farbfeld
- gimp2Plugins.fourier
- gimp2Plugins.gimplensfun
- gimp2Plugins.gmic
- gimp2Plugins.lightning
- gimp2Plugins.lqrPlugin
- gimp2Plugins.texturize
- gimp2Plugins.waveletSharpen
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.resynthesizer
- gnome-photos
- xapp-thumbnailers

---

toppler
<pre>generating 3 layers
putting tower as layer 2 with speed 1/1
image scroller3_colors.png, size (640,480), at (0,0), speed 1/2, repeat 640
image scroller2_colors.png, size (640,480), at (0,0), speed 1/1, repeat 640
tower, speed 1/1
image scroller1_colors.png, size (640,480), at (0,0), speed 2/1, repeat 640

 saving...
( cd _build &amp;&amp; ./tools/assembler vm cross_rgb cross_pov/*.png )
  loading images
  modifying colors
  saving
  colors into cross_rgb_colors.png
  mask into cross_rgb_colors.png
( cd _build &amp;&amp; convert cross_rgb_mask.png -colors 256 PNG8:cross_mask.png )
WARNING: The convert command is deprecated in IMv7, use &quot;magick&quot; instead of &quot;convert&quot; or &quot;magick convert&quot;

( cd _build &amp;&amp; convert cross_rgb_colors.png -colors 256 PNG8:cross_colors.png )
WARNING: The convert command is deprecated in IMv7, use &quot;magick&quot; instead of &quot;convert&quot; or &quot;magick convert&quot;
</pre>
