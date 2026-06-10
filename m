From: "maikelthedev" <maikelthedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elephant: services.elephant.enable = true; doesn't launch elephant
Date: Wed, 10 Jun 2026 14:31:50 +0000
Message-ID: <530379.c4671333617@nixpkgs.nixlore.dev>
In-Reply-To: <530379@nixpkgs.nixlore.dev>
References: <530379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530379#issuecomment-4671333617
X-GitHub-Login: maikelthedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Services is AFAIK for system-wide packages, if I need something user specific then it should appear on the docs when searching for elephant as systemd.<user>.services.elephant.enable = true; possibly elsewhere (home-manager) that should both install it, enable it and start it.

But there's no such thing [here](https://search.nixos.org/options?channel=26.05&query=elephant)

I fixed it with what you said, but that makes nixos **imperative** not declarative. If it needs to be started manually, there should be a note in the docs pointing that out, everything else with service.<some_service>.enable = true; automatically installs, enables and starts the service.
