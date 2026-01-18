From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] part-db: 1.14.5 -> 2.4.0
Date: Sun, 18 Jan 2026 19:26:46 +0000
Message-ID: <478418.r3675699652@nixpkgs.nixlore.dev>
In-Reply-To: <478418@nixpkgs.nixlore.dev>
References: <478418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478418#pullrequestreview-3675699652
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a comment, perhaps it would be nice to remove parts that are not really required. IMO, building the autoload files is the responsibility of the builder, it shouldn't be done in here.
