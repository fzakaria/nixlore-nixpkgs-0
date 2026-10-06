From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] libsecret: fix build on darwin
Date: Tue, 06 Oct 2026 23:58:43 +0000
Message-ID: <570906.r5435852003@nixpkgs.nixlore.dev>
In-Reply-To: <570906@nixpkgs.nixlore.dev>
References: <570906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570906#pullrequestreview-5435852003
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks good to me, builds fine.

it would be nice to use a regular `(lib.mesonEnable "test_setup" finalAttrs.finalPackage.doCheck)`, but that can be a later cleanup on `staging{,-26.05}` when we're not rebuild concerned.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
