From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel.agent: grant journal access for systemd service logs
Date: Fri, 23 Oct 2026 17:27:01 +0000
Message-ID: <577045.r5632053183@nixpkgs.nixlore.dev>
In-Reply-To: <577045@nixpkgs.nixlore.dev>
References: <577045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577045#pullrequestreview-5632053183
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm starting to question if `DynamicUser` is a good idea for system daemon that touches A LOT of components.
