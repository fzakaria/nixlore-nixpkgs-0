From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp: enable strictDeps and structuredAttrs
Date: Mon, 08 Jun 2026 15:42:53 +0000
Message-ID: <526359.r4451070697@nixpkgs.nixlore.dev>
In-Reply-To: <526359@nixpkgs.nixlore.dev>
References: <526359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526359#pullrequestreview-4451070697
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Not my package, but change seems fine to me. `.passthru.tests` are regular packages that either were getting rebuilt anyway, or experienced no change of build-relevant inputs & got fetched from cache.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 526359`
Commit: `b08f5240c34dd997c981e2313a77306715abe769`

---
### `x86_64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- gimpPlugins.bimp
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- gimpPlugins.gimplensfun
- gimpPlugins.lqrPlugin
- gimpPlugins.texturize
- gimpPlugins.waveletSharpen

  :white_check_mark: 6 packages built:

- gimp (gimpPlugins.gimp)
- gimp-with-plugins
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.resynthesizer
- xapp-thumbnailers

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
