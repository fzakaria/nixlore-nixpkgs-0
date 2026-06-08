From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-appservice-discord: drop
Date: Mon, 08 Jun 2026 02:11:09 +0000
Message-ID: <529299.r4446273874@nixpkgs.nixlore.dev>
In-Reply-To: <529299@nixpkgs.nixlore.dev>
References: <529299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529299#pullrequestreview-4446273874
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The matrix-appservice-discord already had a long period of inactivity before receiving a new release in the past.
I've just poked upstream (https://github.com/matrix-org/matrix-appservice-discord/issues/935), so let's wait a bit (perhaps a month) before considering it unmaintained and dropping it from nixpkgs.

If it is indeed dead, I'm fine (as package and module maintainer) with it being removing on master/unstable.
We should however keep it in the current stable branch (26.05).
(So issue https://github.com/NixOS/nixpkgs/issues/527654 should not be closed by this, and PR https://github.com/NixOS/nixpkgs/pull/528500 should be rebased to 26.05)
