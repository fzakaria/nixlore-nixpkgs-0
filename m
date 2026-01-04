From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Sun, 04 Jan 2026 16:02:45 +0000
Message-ID: <428369.c3708207929@nixpkgs.nixlore.dev>
In-Reply-To: <428369@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#issuecomment-3708207929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not only about security but also about updates like bumping the default gcc being used or other library updates or default compiler flags which all becomes harder to manage over time when old libraries are used. Also nixpkgs versions of packages sometimes also have custom patches to work correctly on NixOS.

I do not have the time to micro manage this but for libraries already in nixpkgs like with zstd or captstone we should consider devendoring them. For anything not already in nixpkgs it is probably fine for the time being to use the vendored package.
