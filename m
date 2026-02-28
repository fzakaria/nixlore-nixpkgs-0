From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pana: init at 0.23.10
Date: Sat, 28 Feb 2026 10:17:46 +0000
Message-ID: <491086.c3976822998@nixpkgs.nixlore.dev>
In-Reply-To: <491086@nixpkgs.nixlore.dev>
References: <491086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491086#issuecomment-3976822998
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-vdp well, I don't think it was ever a question if the package works. It does. I've included tests and everything is passing. I think even the coding style is more than acceptable. I've implemented most of the feedback I was given so far. But personally, I find some of the feedback might have actually decreased the quality.

Like for example now I'm evaluating meta.position to get the `package_dir` path. And while that definitely works, I can't help but think that `meta.position` is an internal implementation detail that might break in the future and that perhaps my solution from before was better. That said, I hope somebody senior can give a verdict on that because I don't know since I'm a fresh contributor.

Also my update script now uses `nix-update` and `nix-eval` as per feedback above but I've checked `nix-update` source code and it itself actually uses the older `nix-instantiate`. So the question is should I rather use `nix-instantiate` for backwards compatibility?

On a normal day I wouldn't have even debated this stuff but since this PR is becoming so popular I'm trying to go a bit deeper and think about every line of code and be very intentional.


If you have any specific issues with this PR, feel free to point them out.

Thank you for taking the time to look at this PR, I really appreciate it.

@eclairevoyant thank you for your kind thoughts, I do indeed understand the passion developers have. If I was a few years younger I'd probably be more frustrated but given that I'll soon be turning 30 I find myself thinking about the passing of time, life and youth and if I could have lived it better. It kinda makes me focus on more positive side of everything now, enjoy more, laugh etc. A positive thing here is that we'll all learn something, even if some of the feedback was wrong, at least we'll, discuss it, test it and prove it and then we'll all know it. Win-win for everyone. 😂
