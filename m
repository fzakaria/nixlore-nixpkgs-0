From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: fix missing include to <cstdint>
Date: Fri, 06 Feb 2026 19:23:55 +0000
Message-ID: <487730.c3862177563@nixpkgs.nixlore.dev>
In-Reply-To: <487730@nixpkgs.nixlore.dev>
References: <487730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487730#issuecomment-3862177563
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@talyz: As I mentioned above, this is a much simpler fix for the acute build failure that doesn't have the widespread consequences of upgrading to the newest 1.x version.

I'm running the patch on two machines of mine as committed here now -- I've just added it to my config via a NixOS overlay instead of building directly from nixpkgs itself.
