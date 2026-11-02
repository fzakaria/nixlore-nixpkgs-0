From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: include libplist in bootstrap tools
Date: Mon, 02 Nov 2026 02:49:39 +0000
Message-ID: <581469.r5731599986@nixpkgs.nixlore.dev>
In-Reply-To: <581469@nixpkgs.nixlore.dev>
References: <581469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581469#pullrequestreview-5731599986
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

this fixes `stdenvBootstrapTools.arm64-apple-darwin.{build,test}` on current staging-next, which will block channels once that's merged to master: https://hydra.nixos.org/build/351734828. (so you should probably target this fix at staging-next.)

not a darwin knower, but in context of the rest of the file here + the linking to libplist in #564939 + the fact that this fixes our builds/tests, this looks quite reasonable to me.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
