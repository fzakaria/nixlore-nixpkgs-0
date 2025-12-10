From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: micromamba
Date: Wed, 10 Dec 2025 11:19:51 +0000
Message-ID: <456288.c3636604460@nixpkgs.nixlore.dev>
In-Reply-To: <456288@nixpkgs.nixlore.dev>
References: <456288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456288#issuecomment-3636604460
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without backport, this fix won't make it into stable before 26.05. But it works in nixos-unstable (e.g `nix run nixpkgs/nixos-unstable#micromamba`)

I've taken the liberty to request a backport https://github.com/NixOS/nixpkgs/pull/469562
