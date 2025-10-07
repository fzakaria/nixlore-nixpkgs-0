From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmark-gfm: fix cmake 4 build errors
Date: Tue, 07 Oct 2025 19:28:49 +0000
Message-ID: <449569.r3311593577@nixpkgs.nixlore.dev>
In-Reply-To: <449569@nixpkgs.nixlore.dev>
References: <449569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449569#pullrequestreview-3311593577
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built successfully on `x86-64`.
`cmark-gfm` looks inactive upstream, so probably little chance of landing an upstream fix. `cmark` has diverged a lot and also only does cmake min version 3.7, which is not enough.
Therefore, a substitute is reasonable. LGTM.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
