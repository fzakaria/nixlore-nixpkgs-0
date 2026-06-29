From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spellchecker-cli: init at 7.0.3
Date: Mon, 29 Jun 2026 10:36:32 +0000
Message-ID: <522048.c4831508007@nixpkgs.nixlore.dev>
In-Reply-To: <522048@nixpkgs.nixlore.dev>
References: <522048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522048#issuecomment-4831508007
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, but consider adding a [`passthru.updateScript`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates) to make it easily updatable in the future
