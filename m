From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "scx.rustscheds: 1.1.2 -> 1.1.3"
Date: Tue, 25 Aug 2026 09:33:05 +0000
Message-ID: <556288.r5017282774@nixpkgs.nixlore.dev>
In-Reply-To: <556288@nixpkgs.nixlore.dev>
References: <556288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556288#pullrequestreview-5017282774
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think it's worth reverting, considering `scx_ladv` is one of the more popular scx scheduler and there is no fix upstream.

It should also be backported to `release-26.05`.

Reviewed-by: Gliczy <Gliczy@users.noreply.github.com>
