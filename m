From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: init at 0.1.6-alpha.1
Date: Sat, 12 Sep 2026 00:51:34 +0000
Message-ID: <554081.c5642312572@nixpkgs.nixlore.dev>
In-Reply-To: <554081@nixpkgs.nixlore.dev>
References: <554081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554081#issuecomment-5642312572
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw a similar mismatch while packaging it. I don't remember the trigger, but building while changing the definition for the package seemed to get the nix store to reuse something it shouldn't in the build process.

Not sure if fiddling with the version would help, but I remember that it went away on the machine that was failing to build when the version bumped and the entries in the nix store stopped messing things up.
