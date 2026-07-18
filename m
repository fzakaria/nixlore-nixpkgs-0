From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scenefx: 0.4.1 -> 0.5
Date: Sat, 18 Jul 2026 10:04:39 +0000
Message-ID: <542944.r4728285993@nixpkgs.nixlore.dev>
In-Reply-To: <542944@nixpkgs.nixlore.dev>
References: <542944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542944#pullrequestreview-4728285993
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Breaks current nixpkgs versions of swayfx and mango. Maybe preserve the old version as `scenefx_0_4` and update the library only as part of the update PR to either swayfx or mango, where 0.5 is actually required. Once nothing depends on `scenefx_0_4` anymore, it can be dropped.
