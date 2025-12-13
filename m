From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/acl: init
Date: Sat, 13 Dec 2025 15:48:21 +0000
Message-ID: <462597.c3649556892@nixpkgs.nixlore.dev>
In-Reply-To: <462597@nixpkgs.nixlore.dev>
References: <462597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462597#issuecomment-3649556892
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Me and @balsoft also figured out _a_ way of having this as an `acl` passthru, but it's a bit hacky, making me hesitant to upstream it, but here it is for future reference: https://github.com/NixOS/nixpkgs/commit/33c5a6329ea37d03308df54056db559ce034e000#diff-bf918d7f48f6a34a4a1acb33373dee717cff2c3f5503a7ca41d90e5f289faf1e
