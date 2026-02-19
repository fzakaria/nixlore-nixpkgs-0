From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: fix GOFLAGS for structuredAttrs
Date: Thu, 19 Feb 2026 08:56:36 +0000
Message-ID: <470709.c3925717363@nixpkgs.nixlore.dev>
In-Reply-To: <470709@nixpkgs.nixlore.dev>
References: <470709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470709#issuecomment-3925717363
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for getting back to this so late.

When I made this PR I just moved `GOFLAGS` since the `env` attribute already existed so it seemed the way to go.

After having encountered the pattern multiple times now, I think the proper solution may be to change the merge order: https://github.com/NixOS/nixpkgs/pull/492019 if anyone would care to take a look / check if it helps their problem?
