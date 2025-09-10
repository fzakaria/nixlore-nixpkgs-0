From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] COSMIC Beta
Date: Wed, 10 Sep 2025 14:43:43 +0000
Message-ID: <440950.c3275306692@nixpkgs.nixlore.dev>
In-Reply-To: <440950@nixpkgs.nixlore.dev>
References: <440950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440950#issuecomment-3275306692
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `"DISABLE_IF_EXISTS=/iso/nix-store.squashfs"` just flag goes at the end or you get an error from `just` in the `installPhase`.

I submitted a change upstream, so we can add an environment variable to override it
