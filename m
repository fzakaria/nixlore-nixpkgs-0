From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wangle: work around socket path length error on Darwin
Date: Fri, 29 Aug 2025 16:12:05 +0000
Message-ID: <438139.c3237553028@nixpkgs.nixlore.dev>
In-Reply-To: <438139@nixpkgs.nixlore.dev>
References: <438139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438139#issuecomment-3237553028
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would prefer not to merge workarounds into the Nixpkgs tree for this, this is a general regression of the build directory change (see https://git.lix.systems/lix-project/lix/issues/913) that I have a stack of almost‐completed patches fixing (it was merged and then reverted due to some issues with `/tmp` being a symlink but I hope to get back to it this weekend or next week).
