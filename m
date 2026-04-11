From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] requireFile: don't perform Bash expansion
Date: Sat, 11 Apr 2026 18:21:37 +0000
Message-ID: <508672.r4094059657@nixpkgs.nixlore.dev>
In-Reply-To: <508672@nixpkgs.nixlore.dev>
References: <508672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508672#pullrequestreview-4094059657
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. I pushed one more `requireFile` fix I found in `pkgs/games/vessel/default.nix`. Likely there will be a tiny amount of out-of-tree breakage but it's fine given the release note.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
