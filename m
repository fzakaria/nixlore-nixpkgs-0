From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apostrophe: 3.4 -> 3.5
Date: Sat, 31 Oct 2026 22:56:17 +0000
Message-ID: <576276.c6550257499@nixpkgs.nixlore.dev>
In-Reply-To: <576276@nixpkgs.nixlore.dev>
References: <576276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576276#issuecomment-6550257499
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Our pandoc isn't new enough to include [jgm/pandoc@c73a35a](https://github.com/jgm/pandoc/commit/c73a35a2e7ed1144132f1e533b4f0ae4c3648143), so we'd need to revert the relevant commit in apostrophe for now.

They put the change in a commit bumping all deps which fails if reverted and is not the best idea to revert… https://gitlab.gnome.org/World/apostrophe/-/commit/71205f634dc35e5a4fae7e7a3d3480472e475b37

Regarding @Aleksanaa's bug I guess that should be fixed upstream? Gives me `/` as cwd.

Oof :D
