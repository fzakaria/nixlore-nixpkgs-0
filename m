From: "notgne2" <notgne2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openclaw: init at 2026.2.26
Date: Mon, 23 Mar 2026 18:45:22 +0000
Message-ID: <485407.rc2976910493@nixpkgs.nixlore.dev>
In-Reply-To: <485407.rc2973094093@nixpkgs.nixlore.dev>
References: <485407@nixpkgs.nixlore.dev> <485407.rc2973094093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485407#discussion_r2976910493
X-GitHub-Login: notgne2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rolldown/package.nix b/pkgs/by-name/ro/rolldown/package.nix

I was referring to the description. GitHub decided this time to just... not highlight the line number I commented on, for some reason.

While openclaw might use rolldown, I don't believe rolldown has anything to do with openclaw. If this is a special/weird packaging of rolldown specifically for openclaw, then it probably shouldn't exist as `pkgs.rolldown`, if not, then the description should probably be changed.
