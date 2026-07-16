From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yosys: 0.62 -> 0.67
Date: Thu, 16 Jul 2026 20:18:53 +0000
Message-ID: <542197.c4996203240@nixpkgs.nixlore.dev>
In-Reply-To: <542197@nixpkgs.nixlore.dev>
References: <542197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542197#issuecomment-4996203240
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you rebase this on top of the merged glasgow build fixes, and check glasgow builds again?

glasgow might not work with 0.67 just yet, due to https://github.com/GlasgowEmbedded/glasgow/pull/1196#issuecomment-4996070301 (at least on their current main, not sure about the version we package currently)
