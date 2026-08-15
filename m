From: "yaaaarn" <yaaaarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiktok-sans: init at 4.000
Date: Sat, 15 Aug 2026 17:06:59 +0000
Message-ID: <552841.c5303311796@nixpkgs.nixlore.dev>
In-Reply-To: <552841@nixpkgs.nixlore.dev>
References: <552841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552841#issuecomment-5303311796
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552841`
Commit: `fda9e5eb0d81fc8a735a284e08e50c305ed20be7`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tiktok-sans

---

tiktok-sans
<pre>                      ~~~~~~~~~~~~~~~^
        data=font.flavorData, transformedTables=transform_tables
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/ibjwcqw30wcg81y5gg72fbmc2fhxmhcz-python3-3.14.7-env/lib/python3.14/site-packages/fontTools/ttLib/woff2.py&quot;, line 1307, in __init__
    raise ImportError(&quot;No module named brotli&quot;)
ImportError: No module named brotli

[176/257] buildOTF
/nix/store/28jjaaqi0brk9lb01hxfc7vy6cv19msv-python3-3.14.7-env/bin/fontmake --output-path /nix/var/nix/b/252czakw71h0hx2rangz2lnbk0/tmpo1e826_2 -o otf -u instance_ufos/TikTokSans12pt-BoldItalic.ufo.json --filter ... --filter FlattenComponentsFilter --filter DecomposeTransformedComponentsFilter --verbose DEBUG

[177/257] buildOTF
/nix/store/28jjaaqi0brk9lb01hxfc7vy6cv19msv-python3-3.14.7-env/bin/fontmake --output-path /nix/var/nix/b/252czakw71h0hx2rangz2lnbk0/tmpvbwaymyv -o otf -u instance_ufos/TikTokSans12pt-ExtraBoldItalic.ufo.json --filter ... --filter FlattenComponentsFilter --filter DecomposeTransformedComponentsFilter --verbose DEBUG

[178/257] buildOTF
/nix/store/28jjaaqi0brk9lb01hxfc7vy6cv19msv-python3-3.14.7-env/bin/fontmake --output-path /nix/var/nix/b/252czakw71h0hx2rangz2lnbk0/tmpxy4um1py -o otf -u instance_ufos/TikTokSans12pt-BlackItalic.ufo.json --filter ... --filter FlattenComponentsFilter --filter DecomposeTransformedComponentsFilter --verbose DEBUG
ninja: build stopped: subcommand failed.
make: *** [Makefile:33: build.stamp] Error 1</pre>
