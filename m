From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SML/NJ 2026.1
Date: Wed, 29 Apr 2026 14:48:25 +0000
Message-ID: <514732.c4344837299@nixpkgs.nixlore.dev>
In-Reply-To: <514732@nixpkgs.nixlore.dev>
References: <514732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514732#issuecomment-4344837299
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current projects that depend on smlnj (ex. twelf) compile fine with the SML/NJ 2026.1.
To satisfy nixpkgs-vet I can move the legacy version of SML/NJ to `pkgs/by-name/sm/smlnj-legacy`, or just drop the legacy build entirely.
