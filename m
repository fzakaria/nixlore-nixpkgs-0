From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule: default to 1.27
Date: Fri, 09 Oct 2026 01:53:29 +0000
Message-ID: <570062.c6072642976@nixpkgs.nixlore.dev>
In-Reply-To: <570062@nixpkgs.nixlore.dev>
References: <570062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570062#issuecomment-6072642976
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a quick statement of intent: we need to be on 1.27 for 26.11, so unless we find some catastrophic bugs while testing, i intend to merge this for the next staging-next cycle (in about two weeks). that should give us enough time (notably, zhf) to handle any regressions (e.g. pinning packages to 1.26) for any reason, since historically there has been *some* amount of breakage from go updates despite go's compatibility promise.
