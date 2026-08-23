From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: 4.14.1 -> 4.18.0
Date: Sun, 23 Aug 2026 08:43:06 +0000
Message-ID: <524710.c5385119259@nixpkgs.nixlore.dev>
In-Reply-To: <524710@nixpkgs.nixlore.dev>
References: <524710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524710#issuecomment-5385119259
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried building mastodon on this branched rebased against master and invalidated the vendor hash, too, and it seemed to work for me.

Current version of Mastodon in master ([v4.6.6](https://github.com/NixOS/nixpkgs/blob/dd984549c11ecec998d354f98ccbe190cfc97b14/pkgs/by-name/ma/mastodon/source.nix#L9)) has an already updated to lock file metadata version 10 (Yarn v4.15) so no patch needed there: https://github.com/mastodon/mastodon/blame/v4.6.6/yarn.lock#L5
