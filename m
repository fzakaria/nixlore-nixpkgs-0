From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joypixels: 9.0.0 -> 11.0.0
Date: Sun, 04 Oct 2026 12:52:28 +0000
Message-ID: <569431.r5406237773@nixpkgs.nixlore.dev>
In-Reply-To: <569431@nixpkgs.nixlore.dev>
References: <569431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569431#pullrequestreview-5406237773
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look okay:

- https://joypixels.com/blog/jp_11_the_big_smiley_refresh
- https://joypixels.com/blog/joypixels-10-our-best-emoji-ever-released

Renders okay in gnome-font-viewer.

Comparing the output of `file $(nix-build --no-out-link -E '(import ./. { config = { allowUnfreePackages = [ "joypixels" ]; joypixels.acceptLicense = true; }; }).joypixels')/share/fonts/truetype/joypixels-android.ttf`

```diff
-/nix/store/g27scl1g2i5xk2cs6fp6yks81070czfv-joypixels-9.0.0/share/fonts/truetype/joypixels-android.ttf: TrueType Font data, 13 tables (FontKit), 1st "CBDT", 15 names, Microsoft, language 0x409, Copyright 2024 JoyPixels Inc.JoyPixelsRegularVersion 9.0JoyPixels is a trademark of JoyPixels In
+/nix/store/j169zkjwlymjc5cqcawgvbcv1pgdvwim-joypixels-11.0.0/share/fonts/truetype/joypixels-android.ttf: TrueType Font data, 13 tables (FontKit), 1st "CBDT", 15 names, Microsoft, language 0x409, Copyright 2026 JoyPixels Inc.JoyPixelsRegularVersion 11.0JoyPixels is a trademark of JoyPixels I
```

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
