From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audacity: Crashes with "Unable to initi"... something about "Inappropriate ioctl"
Date: Sun, 04 Jan 2026 16:17:49 +0000
Message-ID: <476865.c3708219544@nixpkgs.nixlore.dev>
In-Reply-To: <476865@nixpkgs.nixlore.dev>
References: <476865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476865#issuecomment-3708219544
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this with:

```
nix run github:NixOS/nixpkgs/a6c3a6141ec1b367c58ead3f7f846c772a25f4e5#audacity # commit from your nix info
```

Or

```
nix run github:NixOS/nixpkgs/7e791ee2d4e8365fd3f48b58ec95141a118d5076#audacity # master
```

What window manager/desktop environment are you using?
