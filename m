From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: libbluray -> libbluray-full
Date: Mon, 05 Jan 2026 15:15:59 +0000
Message-ID: <477154.c3710848745@nixpkgs.nixlore.dev>
In-Reply-To: <477154@nixpkgs.nixlore.dev>
References: <477154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477154#issuecomment-3710848745
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It only grew from 39.9M to 43.5M, and both x86_64-linux and aarch64-linux are still supported, no unfree dependencies included. Looks good.

```
=> nix path-info -f . libbluray-full -hS
/nix/store/99nrammwa8bg2wlrpyjh6w2wcrndk8h1-libbluray-1.4.0       43.5 MiB

=> nix path-info -f . libbluray -hS
/nix/store/xdbypnrrvf838hfc4r080nwv3pcax8kc-libbluray-1.4.0       39.9 MiB
```
