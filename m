From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/92] vimPlugins.{BufOnly-vim, caw-vim, colorizer, Colour-Sampler-Pack, ...}: override license
Date: Sun, 24 May 2026 15:54:24 +0000
Message-ID: <522003.c4529237108@nixpkgs.nixlore.dev>
In-Reply-To: <522003@nixpkgs.nixlore.dev>
References: <522003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522003#issuecomment-4529237108
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just sanity check each license one time. The only error I found is `caw-vim` which I had set to bsd2, but should be set to bsd3.

I feel this PR has matured enough, I'm gonna remove the draft.

There is still the build failure for teh x86_64-linux tar ball test. I really can't figure this out. I'll ask for a review of NixOS/neovim to review this whole PR and try help me solve the build failure
