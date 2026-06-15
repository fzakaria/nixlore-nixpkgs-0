From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libappimage: add dev output
Date: Mon, 15 Jun 2026 00:13:16 +0000
Message-ID: <524183.r4493836958@nixpkgs.nixlore.dev>
In-Reply-To: <524183@nixpkgs.nixlore.dev>
References: <524183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524183#pullrequestreview-4493836958
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. If you're focused on closure size, you may also want to fix their static/shared libraries - it looks like the package output currently contains static libraries with a _shared suffix (?) and the upstream LIBAPPIMAGE_SHARED_ONLY option doesn't seem to work properly. Maybe https://github.com/AppImageCommunity/libappimage/pull/204 improves the situation, haven't tested it myself.

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
