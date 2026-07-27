From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcap_ng: support building python bindings
Date: Mon, 27 Jul 2026 12:26:52 +0000
Message-ID: <546283.c5091273239@nixpkgs.nixlore.dev>
In-Reply-To: <546283@nixpkgs.nixlore.dev>
References: <546283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546283#issuecomment-5091273239
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was evaluating `libcap_ng` (with its py bindings) as a potential replacement to `libcap` after looking at https://github.com/NixOS/nixpkgs/pull/502310. We could still do that in the future, because python lends itself better to checks and passing json to it, but that needs more work and investigation.
