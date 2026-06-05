From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnat13: fix patch evaluation
Date: Fri, 05 Jun 2026 02:52:40 +0000
Message-ID: <525243.r4432961966@nixpkgs.nixlore.dev>
In-Reply-To: <525243@nixpkgs.nixlore.dev>
References: <525243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525243#pullrequestreview-4432961966
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> @reckenrode is this good to merge? Is there anything else you want? This does fix the build on `x86_64-linux`, and keeps the build on `aarch64-darwin` passing. `x86_64-darwin` is failing in an unrelated way, and will hopefully be fixed by #519065. Haven't tested on `aarch64-linux`, but based on the `x86_64-linux` fixes I would imagine it would also be broken before, and then fixed after this patch.

No other concerns from me.

Reviewed-by: reckenrode <reckenrode@users.noreply.github.com>
