From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Sat, 25 Oct 2025 02:40:02 +0000
Message-ID: <448456.c3445519497@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3445519497
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the very clear repro steps, my bad on that PR having commits that don't eval. I reordered some of the stack to make more sense to me and forgot to ensure every commit was still ok.

I'm hopeful I can find a fix that doesn't require reintroducing rocm-merged-llvm because that was a horrible hack that was bad for closure size, but if not we can revert it and revisit after branch off.
