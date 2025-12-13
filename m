From: "pigsinablanket" <pigsinablanket@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zswap: init module
Date: Sat, 13 Dec 2025 18:36:55 +0000
Message-ID: <470366.c3649695440@nixpkgs.nixlore.dev>
In-Reply-To: <470366@nixpkgs.nixlore.dev>
References: <470366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470366#issuecomment-3649695440
X-GitHub-Login: pigsinablanket
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the main functional benefits of this is making sure the correct compressor is initialized and a more user friendly, less error prone module interface even if it is essentially a wrapper around the sysfs module.

@luochen1990 if you want some inspiration for writing tests for this module, you can look at my defunct pr for adding zswap prior to deciding to create a sysfs module: https://github.com/NixOS/nixpkgs/pull/401335/files#diff-63fa3c8534f428c4303388194910376a071ff01ed7be6f2c057ae83f2f50f3f8
