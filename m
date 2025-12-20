From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: Add more lockdown options
Date: Sat, 20 Dec 2025 12:07:55 +0000
Message-ID: <471670.c3677771844@nixpkgs.nixlore.dev>
In-Reply-To: <471670@nixpkgs.nixlore.dev>
References: <471670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471670#issuecomment-3677771844
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it might be better to block this pr (or at least make a new `service.caddy.hardening` option that defaults to false) until we figure out which hardening knobs won't break installations with plugins

a quick search shows that there are [at least 100 public repos](https://github.com/search?q=lang%3ANix+caddy.withPlugins&type=code) rely on caddy plugins
