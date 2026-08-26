From: "hauntedcupoftea" <hauntedcupoftea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bruno: nixpkgs version looks different compared to downloaded appimage
Date: Wed, 26 Aug 2026 10:54:19 +0000
Message-ID: <479819.c5424278032@nixpkgs.nixlore.dev>
In-Reply-To: <479819@nixpkgs.nixlore.dev>
References: <479819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479819#issuecomment-5424278032
X-GitHub-Login: hauntedcupoftea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello, zombie thread but i think this is related: currently nixpkgs' bruno-cli SAYS it's 4.0.0 but running the actual cli reveals that it is in fact a very old version.

https://github.com/user-attachments/assets/9830742f-4db9-459a-93a0-256f636a52ef

which leads me to believe that the nix packaage is somehow not properly being updated.
for reference, nix run is pulling from unstable.
