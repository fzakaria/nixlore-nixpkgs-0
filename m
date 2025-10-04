From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats/systemd: make format a function
Date: Sat, 04 Oct 2025 13:36:44 +0000
Message-ID: <448460.c3368241411@nixpkgs.nixlore.dev>
In-Reply-To: <448460@nixpkgs.nixlore.dev>
References: <448460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448460#issuecomment-3368241411
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we can do this in a non-breaking way by using `__functor` so that `systemd` and `systemd {}` are equivalent but idk if that's worth it.

I'm unfamiliar with `__functor`, but I could look into it. Do you reckon it would be possible and reasonable to print a deprecation warning during eval when `systemd` is used directly?
