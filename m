From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: disable ntl threading on darwin
Date: Wed, 15 Jul 2026 13:08:35 +0000
Message-ID: <541155.c4980928235@nixpkgs.nixlore.dev>
In-Reply-To: <541155@nixpkgs.nixlore.dev>
References: <541155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541155#issuecomment-4980928235
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I think cargo-culting upstream options is a bad idea given that NTL threading hasn't caused problems on x86_64-linux. It seems like this was introduced in https://github.com/sagemath/sage/issues/20590, back in 2016, due to lack of widespread C++11 support.

Sorry to ask for one more round of review, but can this be scoped to platforms for which we know disabling threads provides tangible benefits? Thanks!
