From: "lonyelon" <lonyelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: move "generic" DM unit to its own option set
Date: Fri, 30 Jan 2026 16:11:17 +0000
Message-ID: <480050.c3824506268@nixpkgs.nixlore.dev>
In-Reply-To: <480050@nixpkgs.nixlore.dev>
References: <480050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480050#issuecomment-3824506268
X-GitHub-Login: lonyelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think putting back that false in the `lib.mkIf` may be enough. Maybe add a comment saying why  it's there lol
