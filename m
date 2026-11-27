From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome: register gnome packages for dbus
Date: Fri, 27 Nov 2026 11:44:32 +0000
Message-ID: <585391.c7217421639@nixpkgs.nixlore.dev>
In-Reply-To: <585391@nixpkgs.nixlore.dev>
References: <585391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585391#issuecomment-7217421639
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a better way to do #573943 that doesn't require explicitly registering all packages that are already in `systemPackages`, so we don't need this PR anymore.
