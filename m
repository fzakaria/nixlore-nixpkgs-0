From: "gofman" <gofman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: `nix store optimise` breaks wine
Date: Tue, 23 Sep 2025 01:51:23 +0000
Message-ID: <444543.c3322093440@nixpkgs.nixlore.dev>
In-Reply-To: <444543@nixpkgs.nixlore.dev>
References: <444543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444543#issuecomment-3322093440
X-GitHub-Login: gofman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar issue may happen with native Linux apps or with Windows apps which rely on file identification themselves (seen through Windows API which may also depend on inode number). Working something around Wine own modules is not a full solution.
