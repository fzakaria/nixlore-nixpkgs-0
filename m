From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats/systemd: make format a function
Date: Sat, 04 Oct 2025 11:51:26 +0000
Message-ID: <448460.c3368158400@nixpkgs.nixlore.dev>
In-Reply-To: <448460@nixpkgs.nixlore.dev>
References: <448460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448460#issuecomment-3368158400
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can do this in a non-breaking way by using `__functor`  so that `systemd` and `systemd {}` are equivalent but idk if that's worth it.
