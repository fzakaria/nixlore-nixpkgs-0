From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-mpv-shim: switch dependency on mpv to mpv-unwrapped
Date: Thu, 03 Dec 2026 16:53:10 +0000
Message-ID: <596761.r6174359315@nixpkgs.nixlore.dev>
In-Reply-To: <596761@nixpkgs.nixlore.dev>
References: <596761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596761#pullrequestreview-6174359315
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Since there's no longer a name collision for `mpv` with this change, line 33 can be shortened from `python3Packages.mpv` to just `mpv`. Not a big deal if it isn't changed now though.

Otherwise, LGTM.

Reviewed-by: connor-grady <connor-grady@users.noreply.github.com>
