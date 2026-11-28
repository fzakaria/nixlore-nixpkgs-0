From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/automx2: add domains option
Date: Sat, 28 Nov 2026 11:16:09 +0000
Message-ID: <583994.r6097430989@nixpkgs.nixlore.dev>
In-Reply-To: <583994@nixpkgs.nixlore.dev>
References: <583994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583994#pullrequestreview-6097430989
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am also considering using mkRemovedOptionModule for domain instead of just reusing it, as that would be more neat, however it would be breaking. Feedback would be appreciated on this point.

`mkRemovedOptionModule` is exactly right here! You can post in https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable if you're worried about people getting affected without knowing :)

> Also unsure, whether this is "significant".

Since there's no really crazy stuff going on here, you're fine. "Significant" changes are when  large parts of the logic of a module changes.
