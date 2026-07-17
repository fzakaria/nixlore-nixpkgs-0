From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalamine: add setup hook and helper functions
Date: Fri, 17 Jul 2026 22:57:42 +0000
Message-ID: <542443.r4726732857@nixpkgs.nixlore.dev>
In-Reply-To: <542443@nixpkgs.nixlore.dev>
References: <542443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542443#pullrequestreview-4726732857
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think passing `pkgs` like this is discouraged for splicing (?) reasons.

look at anki and ankiAddons for an example of a constructed package set like this
