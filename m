From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lgi: Backport fix for GLib 2.88
Date: Mon, 25 May 2026 09:08:00 +0000
Message-ID: <523825.c4533041231@nixpkgs.nixlore.dev>
In-Reply-To: <523825@nixpkgs.nixlore.dev>
References: <523825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523825#issuecomment-4533041231
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the discussion in https://github.com/lgi-devs/lgi/issues/225, it looks like there won't be a new release anytime soon, because none of the current maintainers have the necessary permissions (and I presume they don't have access to the luarocks account either).
I'd say this is one of those cases where we should just use the `scm-1` rockspec until they figure out how to publish new releases.
