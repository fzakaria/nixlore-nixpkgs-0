From: "Plopmenz" <Plopmenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd/tpm2/pcrextend: add pcrosseperator
Date: Mon, 28 Sep 2026 10:05:04 +0000
Message-ID: <542672.c5867784639@nixpkgs.nixlore.dev>
In-Reply-To: <542672@nixpkgs.nixlore.dev>
References: <542672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542672#issuecomment-5867784639
X-GitHub-Login: Plopmenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved under the separate boot.initrd.systemd.tpm2.pcrosseparator.enable option (default false). It also makes more sense to have it's own option than coupling to pcrphases, as it isn't a pcrphase (just performs a similar function). Thank you for the feedback.

I'm not familiar enough with Lanzaboote to suggest a migration path, but I believe with the default disabled it shouldn't be a problem. E.g. Lanzaboote can implement a migration and enable the option when it is ready for it.

Let me know if any further changes are required to merge this @nikstur @Skyb0rg007
