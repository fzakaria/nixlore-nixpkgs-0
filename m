From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-lc: generate Rust bindings
Date: Mon, 15 Jun 2026 02:13:09 +0000
Message-ID: <531534.r4494060882@nixpkgs.nixlore.dev>
In-Reply-To: <531534@nixpkgs.nixlore.dev>
References: <531534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531534#pullrequestreview-4494060882
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm. built and tested on {x86_64,aarch64}-linux. there's maybe a world in which we want `withRustBindings` off-by-default here, and overridden as `aws-lc.override { withRustBindings = true; }` by the theoretical rust-aws-lc-sys but i personally don't feel strongly either way.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
