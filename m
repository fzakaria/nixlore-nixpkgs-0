From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: fix static and cross
Date: Mon, 02 Mar 2026 09:30:33 +0000
Message-ID: <495140.c3983182822@nixpkgs.nixlore.dev>
In-Reply-To: <495140@nixpkgs.nixlore.dev>
References: <495140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495140#issuecomment-3983182822
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd still prefer to have `__structuredAttrs = true;` instead since that moves things towards that goal, but as long as environment variables stay in env and this fixes things I won't complain too much. This also avoids a staging cycle.

I'll make a PR with `__structuredAttrs = true;` for staging later.
