From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: fix static build
Date: Fri, 15 Aug 2025 17:13:22 +0000
Message-ID: <433425.r3124608358@nixpkgs.nixlore.dev>
In-Reply-To: <433425@nixpkgs.nixlore.dev>
References: <433425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433425#pullrequestreview-3124608358
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM

Does it even make sense to have platforms = unix, aka including darwin? Or should we maybe set this to linux only?
