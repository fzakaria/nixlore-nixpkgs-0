From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neofetch: change drop alias
Date: Fri, 20 Mar 2026 08:35:38 +0000
Message-ID: <501520.c4096587742@nixpkgs.nixlore.dev>
In-Reply-To: <501520@nixpkgs.nixlore.dev>
References: <501520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501520#issuecomment-4096587742
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe neowofetch should be packaged separately as well if people just want to use the forked neofetch and not hyfetch?

https://github.com/NixOS/nixpkgs/blob/b40629efe5d6ec48dd1efba650c797ddbd39ace0/pkgs/by-name/hy/hyfetch/package.nix#L31:L40

Should we just remove the renaming part all together, since now that the `neofetch` package is officially dropped so we don't have to worry about executable name collision?
