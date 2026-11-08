From: "paolobarbolini" <paolobarbolini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.plasma-workspace: fix unsandboxed build on Ubuntu hosts
Date: Sun, 08 Nov 2026 12:43:25 +0000
Message-ID: <584932.c6721637083@nixpkgs.nixlore.dev>
In-Reply-To: <584932@nixpkgs.nixlore.dev>
References: <584932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584932#issuecomment-6721637083
X-GitHub-Login: paolobarbolini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ...why the hell are you doing this.

I'm playing around with the `nixos-26.05-small` branch. Something caused KDE to rebuild, and the CI I use to populate my nix cache encountered this issue. I'm not running it on my computer this way :smile:.
