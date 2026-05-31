From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamescope: MangoHud overlay positioned according to nested resolution
Date: Sun, 31 May 2026 11:38:22 +0000
Message-ID: <526142.c4586570979@nixpkgs.nixlore.dev>
In-Reply-To: <526142@nixpkgs.nixlore.dev>
References: <526142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526142#issuecomment-4586570979
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Know issue introduced at https://github.com/flightlessmango/MangoHud/commit/33c2c7ddbb72c15e19a42163d75424d5804f8ec8 - It currently ignores resolution changes and stick by default 1280x800.

You can downgrade mangohud, or set `resolution` in `MANGOHUD_CONFIG`.

Thanks Lauri for the explanation!!
