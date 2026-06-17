From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xquartz: Fix (nontrusted) X forwarding and crashloop
Date: Wed, 17 Jun 2026 05:58:38 +0000
Message-ID: <532397.r4512763600@nixpkgs.nixlore.dev>
In-Reply-To: <532397@nixpkgs.nixlore.dev>
References: <532397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532397#pullrequestreview-4512763600
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry just got back to my Nix machine and saw it was still flagging Linux rebuilds I have added the change to avoid Linux rebuilds since we aren't touching Linux and it'll save Hydra some time. I verified with a `nix-instantiate -A xorg-server` then replaced it with the file from the PR and this change reran and got the exact same store path so this way the derivations don't change.
