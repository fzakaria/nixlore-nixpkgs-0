From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatty: only wrap with PURPLE_PLUGIN_PATH if plugins are set
Date: Sat, 10 Oct 2026 17:16:14 +0000
Message-ID: <572475.r5480045386@nixpkgs.nixlore.dev>
In-Reply-To: <572475@nixpkgs.nixlore.dev>
References: <572475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572475#pullrequestreview-5480045386
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixpkgs-review` fails because of the (indirect) dependency on `olm`, but `NIXPKGS_ALLOW_INSECURE=1 nix build --impure .#chatty` succeeded and resulted in a working binary.

Reviewed-by: chvp <chvp@users.noreply.github.com>
