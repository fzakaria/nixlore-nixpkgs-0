From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/69] treewide: move python packages I maintain to finalAttrs
Date: Mon, 05 Jan 2026 17:58:47 +0000
Message-ID: <476981.c3711517415@nixpkgs.nixlore.dev>
In-Reply-To: <476981@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981#issuecomment-3711517415
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient please see last fixup commit and squash it to the appropriate commit. I found it out in a local checkout with:

```sh
git log -n 60 --format=format:'%s' | cut -d: -f1 | cut -d. -f2 | while read pattr; do
  grep "^  $pattr,$" pkgs/development/python-modules/"$pattr"/default.nix
done
```
