From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyld: 1.0.5 -> 2.0.4
Date: Thu, 15 Jan 2026 18:47:31 +0000
Message-ID: <426413.r3667081468@nixpkgs.nixlore.dev>
In-Reply-To: <426413@nixpkgs.nixlore.dev>
References: <426413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426413#pullrequestreview-3667081468
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The merge conflict is just due to removing `with lib;` from `meta`. Builds on `x86_64-linux` after rebasing on `master` and diff LGTM.

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
