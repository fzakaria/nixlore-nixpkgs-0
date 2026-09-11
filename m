From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kdePackages: Plasma 6.7.5 -> 6.8
Date: Fri, 11 Sep 2026 09:15:45 +0000
Message-ID: <561955.c5632266265@nixpkgs.nixlore.dev>
In-Reply-To: <561955@nixpkgs.nixlore.dev>
References: <561955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561955#issuecomment-5632266265
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so I fixed the session stuff (and also kinda the test, even though it's significantly less useful now). The "slow" issue is not actually anything particular being _slow_, it's KWin somehow blocking the Pipewire event loop, which is really strange. I'm looking into it.
