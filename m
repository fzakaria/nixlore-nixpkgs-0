From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Tue, 11 Aug 2026 08:41:21 +0000
Message-ID: <521962.c5250923695@nixpkgs.nixlore.dev>
In-Reply-To: <521962@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#issuecomment-5250923695
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philocalyst first of all thanks for working on this! No real blockers from my side but as I said I don't have a darwin machine with GUI (only CLI access via SSH) or much knowledge of the OS, so the most I can do here is check if the package builds, which it does.

I'm a bit skeptical about getting this merged, since you said you don't play osu! and I've seen only you and slightly @stepbrobd being intrested in this, and I don't want this to become a maintenance burden with 0 actual users.

Note that we already have darwin support for `osu-lazer-bin` which also has online score submission, so I believe the majority of the players are using that. Personally I only play on the binary version for this very reason.
The source version could be useful if someone strongly prefers source over binary, test patches or if you're a developer of the game I guess (but then most likely you want to build it with dotnet rather than nix due to cached builds).

Currently there's change request from @stepbrobd, if he wants to re-review, we can move forward.
Also, is the literal `'~'` folder creation still an issue?
