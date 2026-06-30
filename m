From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Tue, 30 Jun 2026 18:25:35 +0000
Message-ID: <490985.c4846725953@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#issuecomment-4846725953
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Make sure that the option description formatting will apply correctly on https://search.nixos.org/ (the {.note} syntax)
> 
> It will not, as far as I know. I've tried that before, but given the recent updates to the search website, that might have changed.

I checked with some folks on matrix, it doesn't render fully on search, only the manual (See https://search.nixos.org/options?channel=unstable&query=security.enable#show=option%253Asecurity.enableWrappers). It still hides the `::: {.note}` part though, so there isn't necessarily a downside to having it there. Not sure if those option descriptions show up in the manual at any point.
