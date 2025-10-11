From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBCDrivers.mysql: drop
Date: Sat, 11 Oct 2025 23:00:34 +0000
Message-ID: <451103.c3393719484@nixpkgs.nixlore.dev>
In-Reply-To: <451103@nixpkgs.nixlore.dev>
References: <451103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451103#issuecomment-3393719484
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient I'm not Emily, but I think the answer is hypothetically, yes, if not marked with `#preserve, reason:`. In practice, this doesn't happen, due to no clear timeline on how long to wait and how to warn first (see e.g. #414664). There is movement towards this, though, in #442066 and other PRs.
