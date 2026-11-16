From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/slskd: fails to start after dotnet upgrade 8.0.31 -> 8.0.33
Date: Mon, 16 Nov 2026 03:02:38 +0000
Message-ID: <588861.c6906091560@nixpkgs.nixlore.dev>
In-Reply-To: <588861@nixpkgs.nixlore.dev>
References: <588861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588861#issuecomment-6906091560
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix for this is #581126, but a previous update #544340 contains a breaking change to the module, so I cannot directly backport this change. I was hoping to avoid manually backporting a patch for this issue since 26.11 is almost out, but now it looks like it might be necessary.
