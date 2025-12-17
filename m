From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxfmt: init at 0.18.0
Date: Wed, 17 Dec 2025 14:03:12 +0000
Message-ID: <471658.c3665509706@nixpkgs.nixlore.dev>
In-Reply-To: <471658@nixpkgs.nixlore.dev>
References: <471658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471658#issuecomment-3665509706
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To enable the Prettier integration, we need to build `oxfmt` as a JavaScript package rather than a Rust package. According to the [official documentation](https://oxc.rs/docs/guide/usage/formatter.html#installation), oxfmt should be installed via Node.js, Bun, or Deno.
