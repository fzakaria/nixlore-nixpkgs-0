From: "CherryKitten" <CherryKitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotosocial: 0.20.3 -> 0.21.0
Date: Wed, 25 Feb 2026 19:52:26 +0000
Message-ID: <493993.c3961647993@nixpkgs.nixlore.dev>
In-Reply-To: <493993@nixpkgs.nixlore.dev>
References: <493993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493993#issuecomment-3961647993
X-GitHub-Login: CherryKitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we build the web assets from source instead of downloading a CI artifact? I added the yarn stuff needed for that here: [master...nekowinston:nixpkgs:gts-0.21.0](https://github.com/NixOS/nixpkgs/compare/master...nekowinston:nixpkgs:gts-0.21.0) I've diffed the file trees in `$out/share/gotosocial/web` and all the files should be there.

I'm generally okay with doing that, I don't know why the decision to use the artifact was made originally, but I would make that a seperate PR and keep the update PR to the bare minimum. Feel free to open either an Issue or a PR for it and we can probably discuss it over there.
