From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron-source.electron_37: remove, electron_37-bin: mark as insecure
Date: Sat, 31 Jan 2026 21:20:45 +0000
Message-ID: <485007.rc2750029906@nixpkgs.nixlore.dev>
In-Reply-To: <485007.rc2741079827@nixpkgs.nixlore.dev>
References: <485007@nixpkgs.nixlore.dev> <485007.rc2741079827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485007#discussion_r2750029906
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix

We're still building electron 38 with chromium M140 for a while, are you sure the `chromiumVersionAtLeast "142"` conditionals can be removed?
