From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/draupnir: fix room version 12 compatibility
Date: Sat, 14 Nov 2026 15:53:20 +0000
Message-ID: <588217.c6880127429@nixpkgs.nixlore.dev>
In-Reply-To: <588217@nixpkgs.nixlore.dev>
References: <588217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588217#issuecomment-6880127429
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

turns out i cant do that anyways because its not in by-name, oh well
feel free to merge this one given how trivial it is - we could consider pinning the room version to v12 ontop of this, but that feels futile when the assumption is that it should be working out of the box without users having to think about that.
