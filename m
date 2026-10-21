From: "FraGag" <FraGag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacious: fix plugin translations
Date: Wed, 21 Oct 2026 02:02:08 +0000
Message-ID: <575513.r5594067774@nixpkgs.nixlore.dev>
In-Reply-To: <575513@nixpkgs.nixlore.dev>
References: <575513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575513#pullrequestreview-5594067774
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. I've had a similar fix myself locally for a while (`cp -Lnrs ${audacious-plugins}/share $out`) which I never bothered to upstream! Both methods appear to give the same result.

Reviewed-by: FraGag <FraGag@users.noreply.github.com>
