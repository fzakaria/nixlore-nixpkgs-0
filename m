From: "flashonfire" <flashonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: use env var instead of %d
Date: Sun, 12 Jul 2026 09:00:41 +0000
Message-ID: <540984.r4679745125@nixpkgs.nixlore.dev>
In-Reply-To: <540984@nixpkgs.nixlore.dev>
References: <540984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540984#pullrequestreview-4679745125
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nit: we could probably also remove the execstartpre script and make it two execstartpre entries instead (which would allow systemd to expand %d)

Reviewed-by: flashonfire <flashonfire@users.noreply.github.com>
