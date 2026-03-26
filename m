From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser{,-bin}: rename old pkg, build from source
Date: Thu, 26 Mar 2026 17:06:06 +0000
Message-ID: <503470.c4136673671@nixpkgs.nixlore.dev>
In-Reply-To: <503470@nixpkgs.nixlore.dev>
References: <503470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503470#issuecomment-4136673671
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked through https://arkenfox.github.io/TZP (thanks for the link!), and found the following differences:
#### devices / hardware:
- recursion

this is probably the same as the stack size on creepjs, upstream bug?

#### canvas:
- getImageData (2x)
- toBlob (2x)
- toDataURL (2x)

these are all expected to change with each run.

---
**fixed in the last commits:**

#### ~~fonts:~~
- ~~[base sizes] fonts (4 resp. 5 of 11)~~
- ~~PoC glyphs~~
- ~~actualboundingbox / baseline~~
- ~~emheight / fontboundingbox~~

~~I didn't really wire up the font config stuff. I locally test a build with set `FONTCONFIG_FILE` that should align this.~~

#### ~~elements:~~
- ~~font~~

~~see above.~~
