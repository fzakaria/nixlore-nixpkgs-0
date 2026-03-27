From: "dinckelman" <dinckelman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/plasma-login-manager: Sessions are not read/listed correctly
Date: Fri, 27 Mar 2026 12:24:16 +0000
Message-ID: <503852.c4142223597@nixpkgs.nixlore.dev>
In-Reply-To: <503852@nixpkgs.nixlore.dev>
References: <503852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503852#issuecomment-4142223597
X-GitHub-Login: dinckelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please test [#504074](https://github.com/NixOS/nixpkgs/pull/504074).

```
error: A definition for option `systemd.services.plasmalogin.environment.XDG_DATA_DIRS' is not of type `null or string or absolute path or package'. Definition values:
┃        - In `/nix/store/9rr46hjfa2dgd79d50bmz96c3b6049sr-source/nixos/modules/services/display-managers/plasma-login-manager.nix':
┃            [
┃              "/nix/store/zbn7gsn8i4iwgy5bd36gjbh5irqsxbkb-desktops/share"
┃            ]
```

Update: Didn't see the follow-up commit, one moment
