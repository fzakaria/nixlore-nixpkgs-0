From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell{,Packages}: use recurseIntoAttrs
Date: Tue, 26 Aug 2025 18:13:41 +0000
Message-ID: <437195.r3156782841@nixpkgs.nixlore.dev>
In-Reply-To: <437195@nixpkgs.nixlore.dev>
References: <437195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437195#pullrequestreview-3156782841
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *think* this simplification should be alright, but "eval and build" is certainly wrong. This is, apart from one additional build, merely a refactor. We already build and eval haskell packages.

Also, I'll want to give @sternenseemann to look at this when he finds the time to do so (no urgency).
