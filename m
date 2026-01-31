From: "barracuda156" <barracuda156@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: xld 20250302: build from source
Date: Sat, 31 Jan 2026 16:40:39 +0000
Message-ID: <482898.c3828807030@nixpkgs.nixlore.dev>
In-Reply-To: <482898@nixpkgs.nixlore.dev>
References: <482898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482898#issuecomment-3828807030
X-GitHub-Login: barracuda156
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@notfirecc Thank you for responding. I kinda fixed the build by now: https://github.com/macos-powerpc/powerpc-ports/commit/01f7ad6b03d67b49f6ce6fd6dd980f9498bf2adc (there are a few minor caveats, see comments in portfile, but the app works). But it would be nice if upstream or someone fixes it in a better way.
P. S. The commit is outrageously huge simply because I had to pick an earlier upstream version of one xib, since it was broken recently. It’s not 22k LoC of my patching lol
