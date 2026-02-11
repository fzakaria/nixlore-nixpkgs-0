From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: stremio 4.4.168 -> stremio-linux-shell v1.0.0-beta.13
Date: Wed, 11 Feb 2026 08:57:09 +0000
Message-ID: <489227.c3883118101@nixpkgs.nixlore.dev>
In-Reply-To: <489227@nixpkgs.nixlore.dev>
References: <489227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489227#issuecomment-3883118101
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Time to pick up #468728 again, I guess. Upstream hasn't seen any major architectural changes anymore since I opened the PR (at least not on `main`), and given that `qt5.qtwebengine` will be removed soon, I think we should move forward with this PR.

One question though: Should this be a new package or an update to the current package?
