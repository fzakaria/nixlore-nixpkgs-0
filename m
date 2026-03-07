From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Contract for files containing secrets
Date: Sat, 07 Mar 2026 00:08:44 +0000
Message-ID: <495303.c4014898331@nixpkgs.nixlore.dev>
In-Reply-To: <495303@nixpkgs.nixlore.dev>
References: <495303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495303#issuecomment-4014898331
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wasn't this answered with the snippet I shared above with `LoadCredential` and `DynamicUser`?

right -- thanks!

> Note that a full cycle never existed

yeah, to be more precise i meant that the consumer would grab some return value from the provider, which seemed not to happen in the back-up ones.
at the time i considered that distinction relevant in the sense that without that i was under the impression that implementation got easier, tho since this PR i'm no longer sure of that.
