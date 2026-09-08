From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfs: reduce test compilation resource usage
Date: Tue, 08 Sep 2026 03:13:44 +0000
Message-ID: <560081.c5578545055@nixpkgs.nixlore.dev>
In-Reply-To: <560081@nixpkgs.nixlore.dev>
References: <560081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560081#issuecomment-5578545055
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I have an opinion on which is better, but both seem to be changing the test binaries and it looks like `checkType = "debug"` is used in other packages. Either way, the current setup is a ton of time and compute, so I agree we should change something.
