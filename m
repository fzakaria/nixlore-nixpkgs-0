From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixVersions.stable: nix_2_28 -> nix_2_31
Date: Sun, 07 Sep 2025 15:17:49 +0000
Message-ID: <440681.c3263845228@nixpkgs.nixlore.dev>
In-Reply-To: <440681@nixpkgs.nixlore.dev>
References: <440681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440681#issuecomment-3263845228
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a perticualr reason to target staging? the rebuild count doesn't seem that high. and i can't find any history of `nixVersions.stable` changes targeting staging. (also can't find the readme in descrption)

I should have linked it.

https://github.com/NixOS/nixpkgs/blob/a4716b0e8b18ffb120aff902016f6e846e50bd2f/pkgs/tools/package-management/nix/README.md#L31-L35

Evidently it has to do with [rebuilds of the NixOS test driver](https://github.com/NixOS/nixpkgs/issues/437208). 

EDIT: @emilazy sniped me
