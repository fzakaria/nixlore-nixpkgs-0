From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] shipwright: 9.0.2 -> 9.0.5
Date: Thu, 14 Aug 2025 15:39:03 +0000
Message-ID: <433677.c3188908676@nixpkgs.nixlore.dev>
In-Reply-To: <433677@nixpkgs.nixlore.dev>
References: <433677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433677#issuecomment-3188908676
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@keenanweaver Thanks for trying this out!

I think there's a bug in the old SDL version when it comes to launching under Wayland, i.e. if I use:

`SDL_VIDEODRIVER=x11 ./results/shipwright-x86_64-linux/bin/soh`

This works fine.
