From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 21 Jan 2026 13:24:47 +0000
Message-ID: <446307.c3778125378@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3778125378
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, luckily crowdsec proivdes a way to [override values](https://docs.crowdsec.net/docs/next/configuration/crowdsec_configuration/#overriding-values). So I just gave `cscli` two config files: The default config file + the config file of the user and it seems to work (at least that how it looks like from my testing).
