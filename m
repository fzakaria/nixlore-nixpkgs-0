From: "not-my-profile" <not-my-profile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cgit: add gitHttpBackend options
Date: Sat, 03 Jan 2026 12:44:55 +0000
Message-ID: <475112.c3707031212@nixpkgs.nixlore.dev>
In-Reply-To: <475112@nixpkgs.nixlore.dev>
References: <475112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475112#issuecomment-3707031212
X-GitHub-Login: not-my-profile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense I'll add assertions :)

Regarding deduplication in the tests the only options I think could sensibly be factored out are `enable` and `scanPath` and `scanPath` also isn't used by the pre-existing config, so I don't think it's worth it.
