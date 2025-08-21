From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release 25.05]: gradia: 1.6.1 -> 1.9.0, add passthru.updateScript, 1.9.0 -> 1.11.1
Date: Thu, 21 Aug 2025 14:11:16 +0000
Message-ID: <435580.c3210780894@nixpkgs.nixlore.dev>
In-Reply-To: <435580@nixpkgs.nixlore.dev>
References: <435580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435580#issuecomment-3210780894
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a few branch resets and cherry-pick issues the checks pass now but I wonder whether I should squash [gradia: fix gtksourceview dependency](https://github.com/NixOS/nixpkgs/pull/435580/commits/2355512a87159ba0ddefe97490a1431a85af78f2) into [gradia: 1.6.1 -> 1.9.0](https://github.com/NixOS/nixpkgs/pull/435580/commits/c69deea986abaa932bdb409a2c7d2ee0391ffdb7) because the fix doesn't make sense on it's own.

However, I assume the original fix commit wouldn't probably be mentioned anymore which could cause problems with the cherry-pick check.

I'll leave it for now and if you know how to deal with it, let me know!
