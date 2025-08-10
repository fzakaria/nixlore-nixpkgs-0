From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.amazonka-test: use src override
Date: Sun, 10 Aug 2025 13:34:29 +0000
Message-ID: <432519.c3172636726@nixpkgs.nixlore.dev>
In-Reply-To: <432519@nixpkgs.nixlore.dev>
References: <432519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432519#issuecomment-3172636726
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't work as the for the long list of services the source is in `"lib/services/${name}"`, but for some other packages such as amazonka-core and amazonka-test it's in `lib/` directly.
