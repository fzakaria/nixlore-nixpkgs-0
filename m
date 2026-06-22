From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeInitrd{,NG}: fix lz4 executable path
Date: Mon, 22 Jun 2026 10:38:56 +0000
Message-ID: <534198.r4543256836@nixpkgs.nixlore.dev>
In-Reply-To: <534198@nixpkgs.nixlore.dev>
References: <534198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534198#pullrequestreview-4543256836
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Definitely odd for the lz4 package to have its dev output first, but I think it's reasonable to handle that oddness here with a common pattern that will continue to work even if lz4's output order is changed.

Reviewed-by: lheckemann <lheckemann@users.noreply.github.com>
