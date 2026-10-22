From: "mrjbq7" <mrjbq7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Thu, 22 Oct 2026 15:54:48 +0000
Message-ID: <573955.c6345120813@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6345120813
X-GitHub-Login: mrjbq7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Factor 0.103, I added ``make-staging-images`` which makes the 11 most common configurations (with and without ui, unicode, math, threads, etc.).  But I still kinda think this approach is flawed for reasons I mentioned above. And it takes awhile, on my MacBook, running that takes 150 seconds and probably 2-3x that on a typical Intel machine?

If you'd like to grab and add a patch (https://github.com/factor/factor/commit/60339b11d028eb243cfe975a1f2cf6d76888a7a9).
