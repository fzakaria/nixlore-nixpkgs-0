From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installFonts: make preInstall hook
Date: Mon, 27 Apr 2026 00:36:55 +0000
Message-ID: <513823.c4323445097@nixpkgs.nixlore.dev>
In-Reply-To: <513823@nixpkgs.nixlore.dev>
References: <513823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513823#issuecomment-4323445097
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this does make the normal installPhase unhelpful for manipulating the fonts beforehand, but mostly that stuff would go in buildPhase, so I think this would be fine actually.
