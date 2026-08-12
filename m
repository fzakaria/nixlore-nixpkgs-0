From: "Swarsel" <Swarsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scenefx: add default version alias that was forgot in #539969
Date: Wed, 12 Aug 2026 07:41:14 +0000
Message-ID: <551672.c5263795050@nixpkgs.nixlore.dev>
In-Reply-To: <551672@nixpkgs.nixlore.dev>
References: <551672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551672#issuecomment-5263795050
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No backwards compatibility was lost because all packages making use of `scenefx` were updated in that PR. 

In my eyes, the better approach is to change `scenefx_0_5` back to `scenefx` in #549685, now that all packages only need 0.5 anyways
