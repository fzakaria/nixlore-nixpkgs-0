From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: Adding a swatch group breaks the palette docker (Krita 6.0.0)
Date: Sat, 25 Apr 2026 21:22:43 +0000
Message-ID: <511894.c4320587431@nixpkgs.nixlore.dev>
In-Reply-To: <511894@nixpkgs.nixlore.dev>
References: <511894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511894#issuecomment-4320587431
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I tried your steps but overall the palette behavior is just very confusing to me and I'm not sure if I'm getting the right result or not.

Could you try this latest appimage build from krita team (which was built with qt 6.11) and confirm if the issue can be reproduced there? https://invent.kde.org/graphics/krita/-/jobs/4331548/artifacts/file/_packaging/krita-6.1.0-prealpha-1bc5daf47f-x86_64.AppImage

That way we might be able to narrow down to see if it's caused by qt version or something else
