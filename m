From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dev86: 1.0.1-unstable-2025-02-12 -> 1.0.1-unstable-2026-05-15
Date: Thu, 04 Jun 2026 03:54:21 +0000
Message-ID: <525628.r4424483310@nixpkgs.nixlore.dev>
In-Reply-To: <525628@nixpkgs.nixlore.dev>
References: <525628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525628#pullrequestreview-4424483310
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry it took me a while to review this. The diff looks fine and all, but this really needs a reverse-dependency build to make sure it doesn't break compilation in any of dev86's downstreams.

Due to Framework's continued inability to make non-faulty mainboards, I'm temporarily out of hardware capable enough to build this, so I can't review this fully.
