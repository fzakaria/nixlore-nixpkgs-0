From: "yaaaarn" <yaaaarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiktok-sans: init at 4.000
Date: Sat, 15 Aug 2026 16:51:20 +0000
Message-ID: <552841.c5303249186@nixpkgs.nixlore.dev>
In-Reply-To: <552841@nixpkgs.nixlore.dev>
References: <552841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552841#issuecomment-5303249186
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552841`
Commit: `a4083b0b2fadff82670683c24cacc5ac1c9b0e88`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tiktok-sans

---

tiktok-sans
<pre>    )
    ^
  File &quot;/nix/store/ibjwcqw30wcg81y5gg72fbmc2fhxmhcz-python3-3.14.7-env/lib/python3.14/site-packages/fontTools/ttLib/woff2.py&quot;, line 1307, in __init__
    raise ImportError(&quot;No module named brotli&quot;)
ImportError: No module named brotli

[173/257] buildOTF
/nix/store/28jjaaqi0brk9lb01hxfc7vy6cv19msv-python3-3.14.7-env/bin/fontmake --output-path /nix/var/nix/b/7gfl7mw2zhn939ich5ikpasgbz/tmpm3cqtysx -o otf -u instance_ufos/TikTokSans12pt-SemiBoldItalic.ufo.json --filter ... --filter FlattenComponentsFilter --filter DecomposeTransformedComponentsFilter --verbose DEBUG

[174/257] buildOTF
/nix/store/28jjaaqi0brk9lb01hxfc7vy6cv19msv-python3-3.14.7-env/bin/fontmake --output-path /nix/var/nix/b/7gfl7mw2zhn939ich5ikpasgbz/tmpou8ldpiy -o otf -u instance_ufos/TikTokSans12pt-BoldItalic.ufo.json --filter ... --filter FlattenComponentsFilter --filter DecomposeTransformedComponentsFilter --verbose DEBUG

[175/257] buildOTF
/nix/store/28jjaaqi0brk9lb01hxfc7vy6cv19msv-python3-3.14.7-env/bin/fontmake --output-path /nix/var/nix/b/7gfl7mw2zhn939ich5ikpasgbz/tmp752pct_u -o otf -u instance_ufos/TikTokSans12pt-ExtraBoldItalic.ufo.json --filter ... --filter FlattenComponentsFilter --filter DecomposeTransformedComponentsFilter --verbose DEBUG

[176/257] buildOTF
/nix/store/28jjaaqi0brk9lb01hxfc7vy6cv19msv-python3-3.14.7-env/bin/fontmake --output-path /nix/var/nix/b/7gfl7mw2zhn939ich5ikpasgbz/tmpzm25egjm -o otf -u instance_ufos/TikTokSans12pt-BlackItalic.ufo.json --filter ... --filter FlattenComponentsFilter --filter DecomposeTransformedComponentsFilter --verbose DEBUG
ninja: build stopped: subcommand failed.
make: *** [Makefile:33: build.stamp] Error 1</pre>
