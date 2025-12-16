From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-plugin-update: updated plugin versioning; vimPlugins: update on 2025-12-15
Date: Tue, 16 Dec 2025 15:40:19 +0000
Message-ID: <470251.c3661181770@nixpkgs.nixlore.dev>
In-Reply-To: <470251@nixpkgs.nixlore.dev>
References: <470251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470251#issuecomment-3661181770
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just realized that version fetching here does not work when there is no token (GraphQL API requires a token). This is the case when people want to add only a single plugin, and it doesn't use the API that much to need a token. I just tested it, and it will set the version to `0-unstable`, then it will be rewritten during the full vimPlugins update.

Blah that's kinda annoying. Could just fallback to using the git ls-remote approach when no token is provided
