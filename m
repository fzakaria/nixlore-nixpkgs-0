From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kavita: 0.8.5.11 -> 0.8.7
Date: Tue, 22 Jul 2025 15:35:45 +0000
Message-ID: <427104.r3043632170@nixpkgs.nixlore.dev>
In-Reply-To: <427104@nixpkgs.nixlore.dev>
References: <427104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427104#pullrequestreview-3043632170
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the contribution!

wrt the restore-migrations patch, we only need to support NixOS users doing 24.11 -> 25.05 and a potential future 25.05 -> 25.11 upgrade.
Given that the last available Kavita version on 24.11 was v0.8.3.2 ([here](https://github.com/NixOS/nixpkgs/blob/24.11/pkgs/servers/web-apps/kavita/default.nix#L13)), we should drop the patches.

We should leave a comment mentioning that upstream has a tendency to drop old migrations, though.
