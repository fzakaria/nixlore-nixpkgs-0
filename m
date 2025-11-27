From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin-media-player: 1.12.0 -> ???
Date: Thu, 27 Nov 2025 08:11:02 +0000
Message-ID: <465340.c3584646723@nixpkgs.nixlore.dev>
In-Reply-To: <465340@nixpkgs.nixlore.dev>
References: <465340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465340#issuecomment-3584646723
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, thanks! I'll cherry-pick those after work.

> mpvqt on nixpkgs is marked broken on darwin

Do we know what's broken exactly? Could somebody paste the failed build log somewhere? 

Is there something preventing us to fix the Nixpkgs derivation instead of vendoring the library?[^1]

[^1]: aside from not having access to a darwin computer. I personally don't have one.
