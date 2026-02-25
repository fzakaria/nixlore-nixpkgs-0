From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 25 Feb 2026 09:44:32 +0000
Message-ID: <446307.c3958030428@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3958030428
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps you could do something like what the Immich module does? See this option's description: https://search.nixos.org/options?channel=25.11&query=services.immich.settings&show=services.immich.settings. I can set the `_secret` attribute to just the name of the systemd credential (without `CREDENTIALS_DIRECTORY`), and it works.

Honestly, they should just create a `lib.types.secretPath` that handles credentials automatically without me having to bug module authors. 😛
