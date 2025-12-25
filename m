From: "spacedentist" <spacedentist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: init at 3.7.5
Date: Thu, 25 Dec 2025 09:58:35 +0000
Message-ID: <470084.c3691251254@nixpkgs.nixlore.dev>
In-Reply-To: <470084@nixpkgs.nixlore.dev>
References: <470084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470084#issuecomment-3691251254
X-GitHub-Login: spacedentist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a suggestion: add automatic updates for the package. https://github.com/NixOS/nixpkgs/tree/nixos-unstable/pkgs#automatic-package-updates

Nice one, I hadn't seen this before. It's easy to add. Not sure if I can test it, it seems that the `nixpkgs-update` command only wants to act on the upstream nixpkgs repository (where this package doesn't exist yet). Couldn't figure out to do the changes purely locally for me to just look at.
