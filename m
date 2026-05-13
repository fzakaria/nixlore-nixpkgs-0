From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: skip flaky syncreplication tests
Date: Wed, 13 May 2026 14:09:26 +0000
Message-ID: <515956.c4441849272@nixpkgs.nixlore.dev>
In-Reply-To: <515956@nixpkgs.nixlore.dev>
References: <515956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515956#issuecomment-4441849272
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this patch need a backport? My understanding is that the current staging branch won't make it to 26.05, and the issue this addresses is part of Zero Hydra Failures, so I would think it needs one, but I don't see an open / merged PR for it.
