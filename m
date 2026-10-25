From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-compute-runtime-legacy1: fix dynamic loading for IGC
Date: Sun, 25 Oct 2026 12:22:39 +0000
Message-ID: <576944.r5643182226@nixpkgs.nixlore.dev>
In-Reply-To: <576944@nixpkgs.nixlore.dev>
References: <576944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576944#pullrequestreview-5643182226
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, since this is the same change as #575155. The final call is up to @fleaz as the maintainer.

Nit: this PR now only touches `intel-compute-runtime-legacy1`, so I'd suggest updating the title accordingly.

The CI failure looks flaky. Could someone with the right permissions re-run it?

Reviewed-by: recutita <recutita@users.noreply.github.com>
