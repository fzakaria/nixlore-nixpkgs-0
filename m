From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/matter-server: Crash on startup
Date: Sat, 29 Aug 2026 12:07:56 +0000
Message-ID: <557643.c5462330064@nixpkgs.nixlore.dev>
In-Reply-To: <557643@nixpkgs.nixlore.dev>
References: <557643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557643#issuecomment-5462330064
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the bug report!

Home-Assistant has deprecated matter-server in favor of matterjs-server, which is also present in unstable:

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ma/matterjs-server/package.nix#L78

I'll be working on an automatic migration for matter-server module users this weekend.
