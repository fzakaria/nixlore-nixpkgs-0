From: "Mershl" <Mershl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] nh-unwrapped: 4.3.2 -> 4.4.0
Date: Sat, 11 Jul 2026 11:51:24 +0000
Message-ID: <538596.c4945436069@nixpkgs.nixlore.dev>
In-Reply-To: <538596@nixpkgs.nixlore.dev>
References: <538596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538596#issuecomment-4945436069
X-GitHub-Login: Mershl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

26.05 users which have `nh.clean.enable` enabled and use home-manager will be affected by https://github.com/nix-community/nh/issues/722, which can remove the active-home of home-manager leaving the user with a home-manager less session.
