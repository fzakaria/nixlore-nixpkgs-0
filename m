From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: launches bun instead of opencode
Date: Sun, 09 Nov 2025 20:23:15 +0000
Message-ID: <460123.c3508804553@nixpkgs.nixlore.dev>
In-Reply-To: <460123@nixpkgs.nixlore.dev>
References: <460123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460123#issuecomment-3508804553
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This actually works... No idea what is going wrong on a NixOS install with the cached package...

Probably, on your setup your using `nixos-unstable` which is behind the `master` (where you probably downloaded `package.nix` from).
