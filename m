From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lrexlib-pcre: drop
Date: Mon, 03 Aug 2026 19:25:15 +0000
Message-ID: <548558.c5170779625@nixpkgs.nixlore.dev>
In-Reply-To: <548558@nixpkgs.nixlore.dev>
References: <548558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548558#issuecomment-5170779625
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont think that's what the linked thread suggested, rather add to overrides.nix

```
lib.optionalAttrs config.allowAliases { lrexlib-pcre = throw "lrexlib-pcre dropped blabla.."; }
```
