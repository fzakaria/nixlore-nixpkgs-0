From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sqlalchemy-views: disable
Date: Sat, 08 Nov 2025 18:57:31 +0000
Message-ID: <459796.r3438534889@nixpkgs.nixlore.dev>
In-Reply-To: <459796@nixpkgs.nixlore.dev>
References: <459796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459796#pullrequestreview-3438534889
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

Side note: Upstream looks pretty abandoned if you ask me, so we might even wanna consider dropping it completely.

- The last real code change and release were in 2023, and the changes made this year didn't even pass CI upstream.
- The package is just a leaf package in nixpkgs. There are no consumers of this library.
- We don't officially support the Python <3.12 package sets anymore anyway.

Reviewed-by: thunze <thunze@users.noreply.github.com>
