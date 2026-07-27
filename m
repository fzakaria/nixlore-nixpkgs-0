From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/systemd-lib: remove optionalAttrs chain
Date: Mon, 27 Jul 2026 20:40:51 +0000
Message-ID: <542083.c5096583801@nixpkgs.nixlore.dev>
In-Reply-To: <542083@nixpkgs.nixlore.dev>
References: <542083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542083#issuecomment-5096583801
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean sure, strictly speaking this'd be a misuse of the function as documented. But the function *does already* exist, and does that very thing. I wouldn't be entirely against stabilizing it for this use case (and maybe introducing some alias that is more appropriate for this use case)
