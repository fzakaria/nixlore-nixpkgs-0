From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vesta-viewer: fix crash on File > Save/Export
Date: Sun, 19 Apr 2026 00:36:17 +0000
Message-ID: <511270.c4274861388@nixpkgs.nixlore.dev>
In-Reply-To: <511270@nixpkgs.nixlore.dev>
References: <511270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511270#issuecomment-4274861388
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it sufficient to just add `wrapGAppsHook3` to `nativeBuildInputs`? I feel that you may have been doing too much. Also separate your PR to two commits, one adding yourself to maintainers, and the other modifying the package.
