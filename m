From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl2-compat: fix build on musl
Date: Tue, 02 Jun 2026 17:28:22 +0000
Message-ID: <527130.c4605151967@nixpkgs.nixlore.dev>
In-Reply-To: <527130@nixpkgs.nixlore.dev>
References: <527130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527130#issuecomment-4605151967
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be surprised if sdl worked at all on windows.
Closest you probably get is some mingw platform, and even then openssl failed to link quite early in the dependency tree last i checked. I wouldn't worry about non-unix systems here until you can show me even a single user we would break. Until then, not worth the effort and we should do what is easiest to maintain. Easiest to maintain here means no unnecessary conditionals if it is just universally applicable for all platforms we care about.
