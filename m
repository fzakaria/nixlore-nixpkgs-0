From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfs: 1.0.0 -> 1.0.1-preview.11
Date: Tue, 22 Sep 2026 15:47:00 +0000
Message-ID: <564589.c5779526863@nixpkgs.nixlore.dev>
In-Reply-To: <564589@nixpkgs.nixlore.dev>
References: <564589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564589#issuecomment-5779526863
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MarcelCoding check out the first commit here. I was able to get memory usage down to <62GB on my 22 cpu instance.

Final full derivation:
* Release buildPhase: 51m21s
* checkPhase: 23m16s
* Total: 1h14m56s
* Tests: 4,844 passed, 141 skipped
* Peak memory: 61.80 GiB

Though I'm still growing in my skepticism of the value of these checks, given their cost.
