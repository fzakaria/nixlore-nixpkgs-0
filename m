From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vg: move NIX_CFLAGS_COMPILE into env for consistency
Date: Mon, 25 May 2026 12:41:07 +0000
Message-ID: <523986.r4356699565@nixpkgs.nixlore.dev>
In-Reply-To: <523986@nixpkgs.nixlore.dev>
References: <523986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523986#pullrequestreview-4356699565
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, I wasn't aware of this move, but I see that it's part of the `structuredAttrs` migration. Are there any drawbacks to having `NIX_CFLAGS_COMPILE` be outside of `env` aside from consistency?

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
