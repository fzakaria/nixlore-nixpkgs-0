From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.41.2 -> 2.41.3
Date: Wed, 24 Dec 2025 20:03:19 +0000
Message-ID: <473698.c3690443966@nixpkgs.nixlore.dev>
In-Reply-To: <473698@nixpkgs.nixlore.dev>
References: <473698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473698#issuecomment-3690443966
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch is [mildly humorous](https://git.kernel.org/pub/scm/utils/util-linux/util-linux.git/commit/?h=stable/v2.41&id=9753e6ad9705104c3b05713f79ad6732cc4c7b30).

I don't think this CVE really is a problem for us unless (somehow) the user's username ends up being huge ([we limit it to 31 characters](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/config/users-groups.nix#L153) anyway), since that's the thing potentially overrunning the /etc/{passwd,shadow} line buffer.
