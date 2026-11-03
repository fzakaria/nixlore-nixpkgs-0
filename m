From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ninja: add ninjaMinimal variant
Date: Tue, 03 Nov 2026 21:35:58 +0000
Message-ID: <582739.c6616008256@nixpkgs.nixlore.dev>
In-Reply-To: <582739@nixpkgs.nixlore.dev>
References: <582739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582739#issuecomment-6616008256
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at this pr and it seems like it only drops build time inputs so the final closure size at runtime will be the same minus a few kb for the docs. So basically “ninjaMinimal” is ninja without the build docs. Idk if that is worth adding a separate program.

Then again if you are compiling your system and not pulling from nixpkgs cache, this could be very valuable
