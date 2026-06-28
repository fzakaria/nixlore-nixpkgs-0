From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] deskflow: 1.25.0 -> 1.26.0
Date: Sun, 28 Jun 2026 20:36:27 +0000
Message-ID: <536433.c4827321432@nixpkgs.nixlore.dev>
In-Reply-To: <536433@nixpkgs.nixlore.dev>
References: <536433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536433#issuecomment-4827321432
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flacks You should be able to backport the fix by commenting `@NixOS/nixpkgs-merge-bot merge`, and it should do the rest.

I would recommend doing this soon, as the package currently fails to build in `nixos-26.05`.
