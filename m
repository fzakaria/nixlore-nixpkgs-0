From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 20 Dec 2025 23:38:41 +0000
Message-ID: <446307.c3678209649@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3678209649
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright. I _completely_ removed the `tmpfiles.settings` and replaced it with `environment.etc` (thanks to https://github.com/NixOS/nixpkgs/issues/445342 for letting me know about it).

Now the user can set a custom path to `config_dir`, etc. (although I didn't test if it's going to break, but I hope it doesn't) as suggested here: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2616403790
