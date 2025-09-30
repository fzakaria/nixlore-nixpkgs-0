From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Tue, 30 Sep 2025 07:36:53 +0000
Message-ID: <434721.c3350412786@nixpkgs.nixlore.dev>
In-Reply-To: <434721@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#issuecomment-3350412786
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

I think there shouldn't be any difference between interactive and non-interactive as far as the test can see, but there might be a race somewhere :/
At least the non-interactive test passes on my machine with your commit...

I'll try to run this for real, but as said above this is probably good enough for now.
Just let me know what you figure out about the test failure first..
