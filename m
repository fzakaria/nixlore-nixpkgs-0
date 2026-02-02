From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: pass -B to sudo on local builds
Date: Mon, 02 Feb 2026 11:02:43 +0000
Message-ID: <486109.r3738725611@nixpkgs.nixlore.dev>
In-Reply-To: <486109@nixpkgs.nixlore.dev>
References: <486109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486109#pullrequestreview-3738725611
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I would prefer us to add an environment variable like `NIX_SSH_OPTS` that appends flags to the `sudo` call than this.

Otherwise people will start random PRs just to add things they feel necessary into the call of `nixos-rebuild-ng`, and this is not sustainable in the long run.
