From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lifeograph: 3.0.3 -> 3.0.4
Date: Thu, 04 Sep 2025 18:48:18 +0000
Message-ID: <440076.c3255113632@nixpkgs.nixlore.dev>
In-Reply-To: <440076@nixpkgs.nixlore.dev>
References: <440076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440076#issuecomment-3255113632
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this package has no maintainers. Hence the suggestion: are you willing to become maintainer of this package, since you seem to be having interest into this program? If so, you can add yourself to [maintainer-list.nix](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix) and then also in the `with lib.maintainers; [ ... ]`, so you'll get pinged whenever someone PRs against the package. Considering you have an update script for this now, maintaining in my experience won't cost you much time. It's just that someone looks after the package.
