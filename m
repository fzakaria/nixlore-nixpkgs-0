From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipaexfont: use installFonts
Date: Fri, 01 May 2026 20:48:40 +0000
Message-ID: <515602.r4213357865@nixpkgs.nixlore.dev>
In-Reply-To: <515602@nixpkgs.nixlore.dev>
References: <515602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515602#pullrequestreview-4213357865
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I wonder why the original derivation installed to `$out/share/fonts/opentype`?

```sh
fc-scan result/share/fonts/truetype/ipaexg.ttf
fc-scan result/share/fonts/truetype/ipaexm.ttf
```

both show

```
	fontformat: "TrueType"(s)
```

Reviewed-by: stephen-huan <stephen-huan@users.noreply.github.com>
