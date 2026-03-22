From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 22 Mar 2026 11:19:46 +0000
Message-ID: <446307.c4106045383@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4106045383
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gaelj
```nix
                  BindPaths = "${cfg.settings.config.config_paths.hub_dir}/.cache:/.cache";
```
I don't know where this comes from but I assume it's from one of your PRs. Do you remember why this is needed (it belongs to the `crowdsec` service)? Can I remove it? (The tests still passed while I removed this line)
