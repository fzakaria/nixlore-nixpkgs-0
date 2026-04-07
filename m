From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $out/share/pixmaps isn't in line with freedesktop specification
Date: Tue, 07 Apr 2026 19:47:13 +0000
Message-ID: <428824.c4201772625@nixpkgs.nixlore.dev>
In-Reply-To: <428824@nixpkgs.nixlore.dev>
References: <428824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428824#issuecomment-4201772625
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should either fix `hicolor-icon-theme` first, or scale the icons down to 512x512. Simply copying the icons into an unusable `hicolor/1024x1024` directory doesn't justify the claim of 'complying with the specification'—it is just pure breakage.

You can continue preparing fixes for things like `fuzzel` this way, if your goal is to make the icons completely unusable across all environments first.
