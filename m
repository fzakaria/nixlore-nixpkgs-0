From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Mon, 20 Apr 2026 18:49:46 +0000
Message-ID: <507728.r4142611715@nixpkgs.nixlore.dev>
In-Reply-To: <507728@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#pullrequestreview-4142611715
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

discord-development and discord-canary work fine.

Vencord override also works fine. OpenASAR is broken though. Even with #511424

We might have to `meta.broken = isDistro && withOpenASAR;`

LGTM overall though

Reviewed-by: Scrumplex <Scrumplex@users.noreply.github.com>
