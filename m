From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: fix "needs: reviewer" label being removed after self review
Date: Sun, 09 Nov 2025 13:28:23 +0000
Message-ID: <460048.r3439979769@nixpkgs.nixlore.dev>
In-Reply-To: <460048@nixpkgs.nixlore.dev>
References: <460048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460048#pullrequestreview-3439979769
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to run `treefmt` (or `nix-shell --run treefmt` if you aren't in the nixpkgs shell), but otherwise this LGTM
