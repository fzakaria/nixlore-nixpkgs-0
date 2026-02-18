From: "andrewgdotcom" <andrewgdotcom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.4.9 -> 2.5.19
Date: Wed, 18 Feb 2026 07:55:48 +0000
Message-ID: <435641.c3919262416@nixpkgs.nixlore.dev>
In-Reply-To: <435641@nixpkgs.nixlore.dev>
References: <435641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435641#issuecomment-3919262416
X-GitHub-Login: andrewgdotcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The FreePG patches are currently maintained for the `master` branch, and generation of LibrePGP formats is gated behind a compliance flag. This also disables PQC, because of the non-standard format, and therefore negates the main justification for upgrading.

Also, despite upstream's claims 2.5.x is not truly "stable" - it is still being built directly from the `master` branch instead of a designated stable branch, and the `master-freepg` patchset therefore requires rebasing more often than the "stable" label implies. I would recommend waiting for 2.6.
