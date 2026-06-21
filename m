From: "yet-another-npc" <yet-another-npc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yfklog: init at 0.7.0
Date: Sun, 21 Jun 2026 14:40:21 +0000
Message-ID: <529899.rc3448585337@nixpkgs.nixlore.dev>
In-Reply-To: <529899.rc3393713641@nixpkgs.nixlore.dev>
References: <529899@nixpkgs.nixlore.dev> <529899.rc3393713641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529899#discussion_r3448585337
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yf/yfklog/package.nix b/pkgs/by-name/yf/yfklog/package.nix

I ended up using installFlags since DESTDIR in upstream Makefile is only consumed during make install.
