From: "iljasrb" <iljasrb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scenefx: 0.4.1 -> 0.5
Date: Sat, 18 Jul 2026 12:37:28 +0000
Message-ID: <542944.c5011277482@nixpkgs.nixlore.dev>
In-Reply-To: <542944@nixpkgs.nixlore.dev>
References: <542944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542944#issuecomment-5011277482
X-GitHub-Login: iljasrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Breaks current nixpkgs versions of swayfx and mango. Maybe preserve the old version as `scenefx_0_4` and update the library only as part of the update PR to either swayfx or mango, where 0.5 is actually required. Once nothing depends on `scenefx_0_4` anymore, it can be dropped.

Thanks for the pr message correction!
Is the proper way to introduce generic.nix file in this situation? Or just follow two file structure like with library openexr for example
