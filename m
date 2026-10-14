From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sl: make use of lib.licenses.sl
Date: Wed, 14 Oct 2026 22:44:36 +0000
Message-ID: <540727.r5525732868@nixpkgs.nixlore.dev>
In-Reply-To: <540727@nixpkgs.nixlore.dev>
References: <540727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540727#pullrequestreview-5525732868
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I agree this seems reasonable.

- Diff LGTM
- Verified that the license URL resolves
- Verified that the rebuilds pass on `x86_64-linux`, minus `lixPackageSets.git.nix-init`, which is an [existing failure](https://hydra.nixos.org/build/349258523)

Reviewed-by: thunze <thunze@users.noreply.github.com>
