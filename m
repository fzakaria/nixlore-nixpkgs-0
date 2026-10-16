From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: use makeBinaryWrapper
Date: Fri, 16 Oct 2026 20:33:39 +0000
Message-ID: <574531.c6224175064@nixpkgs.nixlore.dev>
In-Reply-To: <574531@nixpkgs.nixlore.dev>
References: <574531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574531#issuecomment-6224175064
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs a backport because of the security issues it fixes. `cap_dac_override` with a bash wrapper allows for trivial LPE via `$BASH_ENV`.
