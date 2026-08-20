From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: unable to login to server
Date: Thu, 20 Aug 2026 16:39:35 +0000
Message-ID: <551583.c5358890794@nixpkgs.nixlore.dev>
In-Reply-To: <551583@nixpkgs.nixlore.dev>
References: <551583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551583#issuecomment-5358890794
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think this issue is related to the stale qmlcache issue in `~/.cache/Nextcloud/qmlcache` https://github.com/NixOS/nixpkgs/issues/177720. No more problems with the current build. Kind of odd that this is still an issue since it should've been resolved? Had a similar problem recently with the font cache and had to regenerate with `fc-cache -fr`. Don't like these caching issues, would be nice to have a "fix everything" process on rebuilds lol.
