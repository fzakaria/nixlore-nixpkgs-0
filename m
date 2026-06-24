From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qui: configure via environment variables
Date: Wed, 24 Jun 2026 03:43:59 +0000
Message-ID: <533995.c4785673588@nixpkgs.nixlore.dev>
In-Reply-To: <533995@nixpkgs.nixlore.dev>
References: <533995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533995#issuecomment-4785673588
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed the review changes. I dropped `dataDir` completely (agreed that it's vestigial from #525437). I left my reasoning for keeping the `sessionSecretFile` and `generate-config` as-is in the inline comments. But I'm happy to change those too if preferred.
