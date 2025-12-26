From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: don't pass local flake evaluation flags to remote builders
Date: Fri, 26 Dec 2025 21:24:14 +0000
Message-ID: <474413.r3613895872@nixpkgs.nixlore.dev>
In-Reply-To: <474413@nixpkgs.nixlore.dev>
References: <474413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474413#pullrequestreview-3613895872
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

That is the wrong place to do this. See `models.GroupedNixArgs`. If there are any flags that should be separated just create a new group and add it there.
