From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/meta-maintainers: set option as internal
Date: Wed, 04 Feb 2026 11:24:13 +0000
Message-ID: <482766.c3846874277@nixpkgs.nixlore.dev>
In-Reply-To: <482766@nixpkgs.nixlore.dev>
References: <482766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482766#issuecomment-3846874277
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also wouldn't it sementically make more sense anyway ?

I've blocked this because it seems like a patchwork fix when the root cause (docs generation/downstream module consumption) should be fixed instead. As for semantic sense, I'd leave it to @roberth as the generic modules maintainer.

> About the commit convention, I thought I had followed them, what's wrong with my commit about it?

`feat internal` is meaningless. We don't use the Feat/Fix/Chore commit convention that is common in other development spaces. The use of `meta` without a path prefix is also inaccurate, as this isn't related to the consumption of the maintainer information by `check-meta.nix`. A good commit tile would be something along the lines of `modules/meta-maintainers: set option as internal`
