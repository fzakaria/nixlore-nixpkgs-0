From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: 1.12.0 -> 2.0.0, build with Qt6, clean up
Date: Tue, 16 Dec 2025 13:14:28 +0000
Message-ID: <469223.c3660470453@nixpkgs.nixlore.dev>
In-Reply-To: <469223@nixpkgs.nixlore.dev>
References: <469223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469223#issuecomment-3660470453
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qt5 qtwebengine is marked as insecure and is not present in the cache. Building it takes ~40 minutes on my 12th gen intel i5 laptop CPU. Usability-wise, it's not great.

I'd be in favor of backporting this PR to 25.11.
