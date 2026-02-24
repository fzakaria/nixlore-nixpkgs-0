From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: 3.1.1 -> 3.1.3
Date: Tue, 24 Feb 2026 16:06:28 +0000
Message-ID: <493448.c3953164537@nixpkgs.nixlore.dev>
In-Reply-To: <493448@nixpkgs.nixlore.dev>
References: <493448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493448#issuecomment-3953164537
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, well, the full logs for the failed builds in GitHub CI do point not only at canvas but also at `gif_lib.h`. One way or the other, it is trying to use giflib. I'll apply the patch you alluded to and make sure it still builds on my system (which it should, of course) and we can move forward assuming that it depends on the environment owing to something non-deterministic in the Nix npm build tooling (on Darwin, at least).
