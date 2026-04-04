From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-networkd: Add missing RapidCommit option to DHCPServer
Date: Sat, 04 Apr 2026 07:01:25 +0000
Message-ID: <503885.c4186622924@nixpkgs.nixlore.dev>
In-Reply-To: <503885@nixpkgs.nixlore.dev>
References: <503885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503885#issuecomment-4186622924
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for following up here. Sorry about my incorrect comment above. Since the rebase due to changes on master, the addition of `RapidCommit` isn't part of the mentioned PR anymore since it was added previously.

In your rebased branch, see https://github.com/NixOS/nixpkgs/compare/master...nr-b:nixpkgs:add-rapidcommit#diff-c8a612b3ca275d5797f396ca2c5348e6e77099a9acc085d64cc3a028f52a38a8R1738 and https://github.com/NixOS/nixpkgs/compare/master...nr-b:nixpkgs:add-rapidcommit#diff-c8a612b3ca275d5797f396ca2c5348e6e77099a9acc085d64cc3a028f52a38a8R1757 (a few lines above your changes).

The commit that added `RapidCommit` to `DHCPServer` on master is https://github.com/NixOS/nixpkgs/commit/26d2b87994202633c86e5443e0b93cd03278e84a#diff-c8a612b3ca275d5797f396ca2c5348e6e77099a9acc085d64cc3a028f52a38a8R27-R1738.
