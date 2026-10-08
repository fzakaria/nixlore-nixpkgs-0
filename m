From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zammad: 7.1.3 -> 7.2.2
Date: Thu, 08 Oct 2026 14:37:43 +0000
Message-ID: <568263.c6062275140@nixpkgs.nixlore.dev>
In-Reply-To: <568263@nixpkgs.nixlore.dev>
References: <568263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568263#issuecomment-6062275140
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Args, the `push --force-with-lease` wasn't needed I guess.

Thanks @teutat3s for the info! I built and tested both releases v7.2.1 and v7.2.2, committed the last with 0b911d26442fcc822c0a7c75ad3c3ee707a4f2fc.

Could someone take another look?

Happy to get it merged before 26.11 release freeze. What's your opinion on a backport to 26.05? The breaking change that elasticsearch 7 support is dropped makes me undecided. ping @NetaliDev
