From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: only build GLX on darwin when targetting x11
Date: Mon, 02 Mar 2026 20:45:25 +0000
Message-ID: <495951.c3986820258@nixpkgs.nixlore.dev>
In-Reply-To: <495951@nixpkgs.nixlore.dev>
References: <495951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495951#issuecomment-3986820258
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mesa on Darwin already comes in only indirectly as `libGLX`, would be nice if we could just have separate packages for that and KosmicKrisp? But not sure how much duplication between the two outputs there’d be.
