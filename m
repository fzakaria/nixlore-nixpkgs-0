From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glance: add `configFile` option
Date: Tue, 30 Dec 2025 12:35:15 +0000
Message-ID: <473922.r3618087447@nixpkgs.nixlore.dev>
In-Reply-To: <473922@nixpkgs.nixlore.dev>
References: <473922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473922#pullrequestreview-3618087447
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Looks mostly good at first sight.

Can you also add a NixOS test? A new machine that uses `configFile` would be nice.

Personally I like keeping all my config files in Nix, but I agree for glance it's more verbose and this benefits people who already has a config in yaml.
