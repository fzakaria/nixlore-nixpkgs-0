From: "snorrwe" <snorrwe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-sddm: fix custom background substitution
Date: Mon, 15 Sep 2025 21:30:29 +0000
Message-ID: <442829.c3294025962@nixpkgs.nixlore.dev>
In-Reply-To: <442829@nixpkgs.nixlore.dev>
References: <442829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442829#issuecomment-3294025962
X-GitHub-Login: snorrwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need to explicitly set `CustomBackground` to `false` if no background is provided, since it defaults to `true` now.

Something like this: https://github.com/NixOS/nixpkgs/pull/443138/files
