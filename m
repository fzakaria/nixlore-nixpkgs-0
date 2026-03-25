From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bats: use writeText instead of passAsFile
Date: Wed, 25 Mar 2026 02:04:10 +0000
Message-ID: <498267.c4122625679@nixpkgs.nixlore.dev>
In-Reply-To: <498267@nixpkgs.nixlore.dev>
References: <498267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498267#issuecomment-4122625679
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the slow response. I did start looking a couple weeks ago but got distracted by the test failures and ran out of time to poke at it while trying to manually bisect that. (But I know it is unrelated.) 

I won't object to anyone who groks the goals here merging it. (IIRC infinisil wrote the existing libraries/passAsFile bits.)

But, if you feel like you need my rubber stamp, can you get me up to speed a little on why the first draft was how it was, and why you are reworking it in the latest push?
