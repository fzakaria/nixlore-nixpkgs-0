From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook: only wrap out/$outputBin by default
Date: Mon, 01 Jun 2026 10:06:03 +0000
Message-ID: <526688.r4400245988@nixpkgs.nixlore.dev>
In-Reply-To: <526688@nixpkgs.nixlore.dev>
References: <526688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526688#pullrequestreview-4400245988
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can confirm this fixes #526575, and does so much more elegantly :)
Thanks!

Update: managed to build up to nixosTests.gnome with this
