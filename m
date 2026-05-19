From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vinyl-cache: 9.0.0 -> 9.0.1
Date: Tue, 19 May 2026 22:23:02 +0000
Message-ID: <522042.c4492563132@nixpkgs.nixlore.dev>
In-Reply-To: <522042@nixpkgs.nixlore.dev>
References: <522042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522042#issuecomment-4492563132
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the added patch for the Makefile: If this gets merged, I need to go back to upstream regarding the expectations on statedirs:
- `--with-statedir` pointing to an absolute top-level path breaking the install-data-local target
- how strong the role of a statedir being on an TMPFS is, now that they are putting it back into /var/lib/vinyl-cache/vinyld again

But for now, it is important to get this security patch release in without needing to break the module's stateDir *again*.
