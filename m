From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lux-cli: 0.32.0 -> 0.33.3
Date: Thu, 02 Jul 2026 22:13:13 +0000
Message-ID: <535002.c4870883052@nixpkgs.nixlore.dev>
In-Reply-To: <535002@nixpkgs.nixlore.dev>
References: <535002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535002#issuecomment-4870883052
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for me the build was flaky, but it would eventually succeed.

Guess I'll have to keep an eye on it.
I still don't fully understand how that test fails - it doesn't seem to do anything special that other tests which have been around for a long time don't do.
And we run the same tests in a nix sandbox in Lux's CI...
