From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] vendor patches from opened prs
Date: Sat, 03 Jan 2026 01:15:01 +0000
Message-ID: <476406.c3706566310@nixpkgs.nixlore.dev>
In-Reply-To: <476406@nixpkgs.nixlore.dev>
References: <476406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476406#issuecomment-3706566310
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do I use the commands that you have provided?
```
rg -U -n
  'fetchpatch2?\s*\{[^}]*?\burl\s*=\s*"([^"]+)";' -r '$1' \
  pkgs | grep "github.com"
```
