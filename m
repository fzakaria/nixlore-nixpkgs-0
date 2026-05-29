From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installFonts: add `{include,exclude}Fonts`
Date: Fri, 29 May 2026 22:17:07 +0000
Message-ID: <513516.c4580285475@nixpkgs.nixlore.dev>
In-Reply-To: <513516@nixpkgs.nixlore.dev>
References: <513516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513516#issuecomment-4580285475
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looking at some other fonts that include ttc, I think we do want to include both types after all (ark-pixel-font, for one, there's not many that have them to begin with)

```
  includeFonts = [ "Myrica*" ];
  excludeFonts = [ "*_ReplaceParts" ];
```
