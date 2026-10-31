From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tamsyn: modernize, fix src, remove homepage and downloadPage
Date: Sat, 31 Oct 2026 13:21:40 +0000
Message-ID: <581375.r5722875088@nixpkgs.nixlore.dev>
In-Reply-To: <581375@nixpkgs.nixlore.dev>
References: <581375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581375#pullrequestreview-5722875088
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The source is also unavailable to me and from what i can tell it shouldn't have an impact for other packages:

```
$ rg "tamsyn"
pkgs/by-name/te/termsyn/package.nix
26:    description = "Monospaced font based on terminus and tamsyn";

pkgs/by-name/ta/tamsyn/package.nix
13:  pname = "tamsyn-font";
17:    url = "http://www.fial.com/~scott/tamsyn-font/download/tamsyn-font-${version}.tar.gz";
55:    homepage = "http://www.fial.com/~scott/tamsyn-font/";
56:    downloadPage = "http://www.fial.com/~scott/tamsyn-font/download";
```

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
