From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] [Backport release-26.05] uv: 0.11.21 -> 0.13.7
Date: Sun, 08 Nov 2026 12:52:23 +0000
Message-ID: <584935.c6721725951@nixpkgs.nixlore.dev>
In-Reply-To: <584935@nixpkgs.nixlore.dev>
References: <584935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584935#issuecomment-6721725951
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want a newer uv than 26.05 yields, then you should overlay / override instead.
uv 11.x --> 13.y is a breaking change, which nixpkgs doesn't accept in backports.

nixos 26.11 will be released soon, so anyone who updates regularly will receive the new version soon :)
