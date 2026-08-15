From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.netbox-floorplan-plugin: 0.9.1 -> 0.9.2
Date: Sat, 15 Aug 2026 00:58:38 +0000
Message-ID: <528931.c5299654318@nixpkgs.nixlore.dev>
In-Reply-To: <528931@nixpkgs.nixlore.dev>
References: <528931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528931#issuecomment-5299654318
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for updating this @wegank but this PR will like linger for a bit longer.

It is currently blocked by netbox-floorplan-plugin 0.9.2 having a min netbox version of 4.6.0 (which we don't yet have in nixpkgs as #530025 is still pending). I don't really want to greenlight an update that will make this plugin unusable for most downstream users of nixpkgs.
