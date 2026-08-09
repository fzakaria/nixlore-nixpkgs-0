From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gnome: 50.3 -> 50.4
Date: Sun, 09 Aug 2026 14:51:02 +0000
Message-ID: <550562.c5232119368@nixpkgs.nixlore.dev>
In-Reply-To: <550562@nixpkgs.nixlore.dev>
References: <550562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550562#issuecomment-5232119368
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thunze did you remove the backport label on purpose? Is there something in the update that wouldn't be acceptable for backport?

I removed it for now to prevent a situation where the bot fails to create a backport because https://github.com/NixOS/nixpkgs/pull/550560 isn't merged yet. I'd add the label back once https://github.com/NixOS/nixpkgs/pull/550560 is merged.
