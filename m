From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_audiolib: fix build on darwin
Date: Sat, 08 Nov 2025 19:53:37 +0000
Message-ID: <459827.r3438553008@nixpkgs.nixlore.dev>
In-Reply-To: <459827@nixpkgs.nixlore.dev>
References: <459827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459827#pullrequestreview-3438553008
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

oh and remember to follow commit conventions. Probably something like `SDL_audiolib: unvendor fmt to fix darwin build`, and the whole PR as one commit (because there is really no atomic changes that can be split accross multiple commits here.
