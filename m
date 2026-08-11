From: "blm768" <blm768@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] silverbullet: 2.9.0 -> 2.10.0
Date: Tue, 11 Aug 2026 04:40:41 +0000
Message-ID: <550873.c5249055980@nixpkgs.nixlore.dev>
In-Reply-To: <550873@nixpkgs.nixlore.dev>
References: <550873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550873#issuecomment-5249055980
X-GitHub-Login: blm768
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The design intent seems to have been to keep the main executable's interface pretty much the same, so I think the service actually should work as-is; the only major change is _supposed_ to be that it defaults to the multi-space setup wizard when it doesn't have some other indicator (existing data, configuration values, etc.) that it's supposed to stay single-space. The tests definitely do seem to be broken, though, so I'd better look into that.
