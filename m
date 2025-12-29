From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: 258.3 -> 259
Date: Mon, 29 Dec 2025 16:25:10 +0000
Message-ID: <472008.c3696961448@nixpkgs.nixlore.dev>
In-Reply-To: <472008@nixpkgs.nixlore.dev>
References: <472008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472008#issuecomment-3696961448
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On musl:
- all musl-specific patches can/should be dropped (most fail to apply, all are unnecessary)
- `doCheck` needs to be disabled on musl, as tests fail to link
- the musl-specific `"-D__UAPI_DEF_ETHHDR=0"` can be removed

I'll push the relevant updates to my musl VM shortly.
