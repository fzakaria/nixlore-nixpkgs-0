From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pawn-appetit: init at 0.11.0
Date: Sat, 24 Jan 2026 17:07:25 +0000
Message-ID: <483352.c3795103277@nixpkgs.nixlore.dev>
In-Reply-To: <483352@nixpkgs.nixlore.dev>
References: <483352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483352#issuecomment-3795103277
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it is best to just disable Darwin for now? But the issue is from the framework dependencies and not the app itself. The DNS issue resolving `localhost` on Darwin sounds somehow familiar from the past, but may be more of a specific build machine setup thing?

I switched to `fetcherVersion = 2` with updated hash for the `pnpmDeps`, which looks more maintainable.
