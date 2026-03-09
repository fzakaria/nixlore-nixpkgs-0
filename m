From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pocket-id: add delay between restarts
Date: Mon, 09 Mar 2026 19:24:52 +0000
Message-ID: <497937.r3917694562@nixpkgs.nixlore.dev>
In-Reply-To: <497937@nixpkgs.nixlore.dev>
References: <497937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497937#pullrequestreview-3917694562
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, looks good.
I think I had the same issues back when I used sqlite, so I am vaguely suspecting that the issue is sqlite-specific.
Anyways, the `RestartSec` setting doesn't hurt either way.

Reviewed-by: hesiod <hesiod@users.noreply.github.com>
