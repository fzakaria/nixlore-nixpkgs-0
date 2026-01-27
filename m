From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c0: fix compilation on Linux
Date: Tue, 27 Jan 2026 08:31:34 +0000
Message-ID: <456140.c3803830589@nixpkgs.nixlore.dev>
In-Reply-To: <456140@nixpkgs.nixlore.dev>
References: <456140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456140#issuecomment-3803830589
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be good for merging. The tests waited for a long time before running for some reasons. They look good now.

Dug a bit on the cross compilation and it looks like one should add cross compilation support to `mlton` first, so I'm skipping it atm.
