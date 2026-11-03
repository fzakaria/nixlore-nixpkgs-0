From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: don't set `COOKIE_SECURE=false` by default
Date: Tue, 03 Nov 2026 03:02:07 +0000
Message-ID: <582518.c6594347690@nixpkgs.nixlore.dev>
In-Reply-To: <582518@nixpkgs.nixlore.dev>
References: <582518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582518#issuecomment-6594347690
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this makes sense to me. My only question would be, do we want to gate it on stateVersion? No strong opinion either way, but this could be a breaking changes for existing deployments.
