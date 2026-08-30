From: "TuxCoder" <TuxCoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draupnir: hostfix for broken nodejs 24.19
Date: Sun, 30 Aug 2026 14:20:14 +0000
Message-ID: <557949.c5469223675@nixpkgs.nixlore.dev>
In-Reply-To: <557949@nixpkgs.nixlore.dev>
References: <557949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557949#issuecomment-5469223675
X-GitHub-Login: TuxCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this error is currently not caught  by the nixosTests:
* error is hidden because systemd auto restarts service
* would need to use more functionality than  the current test, eg. `!draupnir ban ...` or something else
