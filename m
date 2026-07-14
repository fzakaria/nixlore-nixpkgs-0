From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] celestia: 1.6.4 -> 1.6.4-unstable-2026-07-02
Date: Tue, 14 Jul 2026 22:43:33 +0000
Message-ID: <540555.c4974693038@nixpkgs.nixlore.dev>
In-Reply-To: <540555@nixpkgs.nixlore.dev>
References: <540555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540555#issuecomment-4974693038
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me nixpkgs review fails unfortunately:
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540555`
Commit: `c25befc02a44392c2d34b2cbbcc679ee7cfca9df`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- celestia

  :white_check_mark: 8 packages built:

- extra-container
- lixPackageSets.git.nix-init
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_95.nix-init, lixPackageSets.stable.nix-init)
- lixPackageSets.lix_2_94.nix-init
- nix-init
- nixos-container
- nixpkgs-manual
- tests.lib-tests

---

celestia
<pre>-- Installing: /nix/store/mrwjyjk1ar504vl2dviw4r1acw4z8df7-celestia-1.6.4-unstable-2026-07-02/share/celestia/shaders/text_vert.glsl
-- Installing: /nix/store/mrwjyjk1ar504vl2dviw4r1acw4z8df7-celestia-1.6.4-unstable-2026-07-02/share/celestia/shaders/tidal_frag.glsl
-- Installing: /nix/store/mrwjyjk1ar504vl2dviw4r1acw4z8df7-celestia-1.6.4-unstable-2026-07-02/share/celestia/shaders/tidal_vert.glsl
-- Installing: /nix/store/mrwjyjk1ar504vl2dviw4r1acw4z8df7-celestia-1.6.4-unstable-2026-07-02/share/celestia/shaders/warpmesh_frag.glsl
-- Installing: /nix/store/mrwjyjk1ar504vl2dviw4r1acw4z8df7-celestia-1.6.4-unstable-2026-07-02/share/celestia/shaders/warpmesh_vert.glsl
-- Installing: /nix/store/mrwjyjk1ar504vl2dviw4r1acw4z8df7-celestia-1.6.4-unstable-2026-07-02/share/celestia/help/CelestiaGuide.html
-- Installing: /nix/store/mrwjyjk1ar504vl2dviw4r1acw4z8df7-celestia-1.6.4-unstable-2026-07-02/share/celestia/help/CelestiaGuide/cellogo.gif
-- Installing: /nix/store/mrwjyjk1ar504vl2dviw4r1acw4z8df7-celestia-1.6.4-unstable-2026-07-02/share/celestia/help/CelestiaGuide/celstyles.css
-- Installing: /nix/store/mrwjyjk1ar504vl2dviw4r1acw4z8df7-celestia-1.6.4-unstable-2026-07-02/share/celestia/help/CelestiaGuide/empty.gif
-- Installing: /nix/store/mrwjyjk1ar504vl2dviw4r1acw4z8df7-celestia-1.6.4-unstable-2026-07-02/share/celestia/help/CelestiaGuide/guide.gif
-- Installing: /nix/store/mrwjyjk1ar504vl2dviw4r1acw4z8df7-celestia-1.6.4-unstable-2026-07-02/share/celestia/help/CelestiaGuide/jquery.js
Running phase: qtOwnPathsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtOwnPathsHook&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
wrapping Qt applications in /nix/store/mrwjyjk1ar504vl2dviw4r1acw4z8df7-celestia-1.6.4-unstable-2026-07-02/bin /nix/store/mrwjyjk1ar504vl2dviw4r1acw4z8df7-celestia-1.6.4-unstable-2026-07-02/sbin /nix/store/mrwjyjk1ar504vl2dviw4r1acw4z8df7-celestia-1.6.4-unstable-2026-07-02/libexec /nix/store/mrwjyjk1ar504vl2dviw4r1acw4z8df7-celestia-1.6.4-unstable-2026-07-02/Applications
wrapping /nix/store/mrwjyjk1ar504vl2dviw4r1acw4z8df7-celestia-1.6.4-unstable-2026-07-02/bin/celestia-qt6
&lt;stdin&gt;: In function &#x27;main&#x27;:
&lt;stdin&gt;:60:6: error: #error makeCWrapper: Unknown argument --unset QT_QPA_PLATFORMTHEME
&lt;stdin&gt;:61:6: error: #error makeCWrapper: Unknown argument --unset QT_STYLE_OVERRIDE</pre>
