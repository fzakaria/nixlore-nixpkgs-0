From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: retry from 0.1 s, doubling up to 1 s
Date: Sun, 29 Nov 2026 08:10:29 +0000
Message-ID: <591014.r6102030297@nixpkgs.nixlore.dev>
In-Reply-To: <591014@nixpkgs.nixlore.dev>
References: <591014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591014#pullrequestreview-6102030297
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, although I would argue reducing the start time to one millisecond might be justified as a _lot_ of things can be computed in that time.

Reviewed-by: l0b0 <l0b0@users.noreply.github.com>
