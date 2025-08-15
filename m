From: "lveneris" <lveneris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] carapace: 1.3.3 -> 1.4.1
Date: Fri, 15 Aug 2025 08:37:38 +0000
Message-ID: <433904.c3190956145@nixpkgs.nixlore.dev>
In-Reply-To: <433904@nixpkgs.nixlore.dev>
References: <433904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433904#issuecomment-3190956145
X-GitHub-Login: lveneris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any particular reason you have elected to include nushell 0.106 in this backport, alongside the suggested carapace update? The proposal was to update carapace alone specifically to avoid breaking other integrations.

If all the other integrations have been confirmed to work with 0.106 then that's good, but if not, this feels like an unnecessary risk.
