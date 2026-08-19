From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perfect_dark: 0-unstable-2026-05-29 -> 0-unstable-2026-08-13
Date: Wed, 19 Aug 2026 17:53:10 +0000
Message-ID: <554337.c5345961717@nixpkgs.nixlore.dev>
In-Reply-To: <554337@nixpkgs.nixlore.dev>
References: <554337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554337#issuecomment-5345961717
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports are always allowed, and encouraged. The only thing that *cannot* be backported are breaking changes. If an application adds something new or fixes a bug, that's backportable. If an application removes or changes a feature in such a way that the user will need to make changes to their workflow in order to adapt, then that's not backportable.
