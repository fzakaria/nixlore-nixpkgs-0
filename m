From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: fix build on case-insensitive filesystems; add install check
Date: Tue, 23 Sep 2025 22:38:10 +0000
Message-ID: <445168.c3325776262@nixpkgs.nixlore.dev>
In-Reply-To: <445168@nixpkgs.nixlore.dev>
References: <445168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445168#issuecomment-3325776262
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`postFetch` on all platforms to resolve the case collision is usually the way to go – I’m not sure exactly the significance of the case‐colliding files here. If they’re not load‐bearing, then ensuring there’s only one should do the trick. If they are, then maybe a patching dance would be required to disambiguate them.
