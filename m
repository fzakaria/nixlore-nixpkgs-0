From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/navidrome: Fails to start with no plugins enabled
Date: Sun, 25 Oct 2026 14:10:33 +0000
Message-ID: <578796.c6398686230@nixpkgs.nixlore.dev>
In-Reply-To: <578796@nixpkgs.nixlore.dev>
References: <578796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578796#issuecomment-6398686230
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This just bit me too, this seems to work:
```nix
services.navidrome.settings."Plugins.Enabled" = false;
```
