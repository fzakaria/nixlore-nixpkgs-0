From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awakened-poe-trade: Force awakened-poe-trade to use electron_43
Date: Mon, 23 Nov 2026 05:20:17 +0000
Message-ID: <591917.c7092319354@nixpkgs.nixlore.dev>
In-Reply-To: <591917@nixpkgs.nixlore.dev>
References: <591917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591917#issuecomment-7092319354
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only 24 packages use Electron 43 right now and it's nearing EOL, so this would need to be changed again in a little over a month.

Unfortunately, it seems like upstream only supports AppImage (https://github.com/SnosMe/awakened-poe-trade/issues/1970) and doesn't accept PRs.
