From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Fri, 12 Dec 2025 11:33:44 +0000
Message-ID: <446307.c3646117388@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3646117388
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi,
I don't have an overview of all the changes, but I would like to leave a comment:
If Prometheus is disabled by default, the command cscli metrics will no longer work (https://github.com/NixOS/nixpkgs/issues/469519#issuecomment-3637362136). This should be mentioned when setting it to false by default.

Oh, good catch hm... I think I'll set it back to `true`. Thank you for pointing that out! https://tornaxo7.de/emojis/peepoAwesome.png
