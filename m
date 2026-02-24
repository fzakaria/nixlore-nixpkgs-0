From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pana: init at 0.23.10
Date: Tue, 24 Feb 2026 04:13:45 +0000
Message-ID: <491086.c3948868035@nixpkgs.nixlore.dev>
In-Reply-To: <491086@nixpkgs.nixlore.dev>
References: <491086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491086#issuecomment-3948868035
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You've misunderstood. You should take action instead of just watching.

I've tested it even before I wrote the previous comment, it works but it doesn't look good to me to implement that. You seem to want me to use a function for a purpose that it was not intended for. Don't get me wrong, I think it's clever but It might confuse new contributors.

You wanted a nix command for package version, I'm just asking to be `nix eval` instead of `nix edit`. I don't see the benefit of the latter in terms of code clarity.
