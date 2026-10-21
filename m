From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] grafana: 13.1.6 -> 13.2.3
Date: Wed, 21 Oct 2026 14:00:46 +0000
Message-ID: <569875.c6317963361@nixpkgs.nixlore.dev>
In-Reply-To: <569875@nixpkgs.nixlore.dev>
References: <569875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569875#issuecomment-6317963361
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grafana has a list of default plugins that their scripts automatically fetch and install when packaging, perhaps we should add those as defaults to the grafana nixos module? https://github.com/grafana/grafana/blob/main/scripts/catalog-plugins-defaults

Then we can avoid breaking backwards-compat
