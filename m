From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] various: refactor, mainly switch to finalAttrs pattern
Date: Sat, 07 Feb 2026 08:47:22 +0000
Message-ID: <487760.rc2777278993@nixpkgs.nixlore.dev>
In-Reply-To: <487760.rc2777085941@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev> <487760.rc2777085941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760#discussion_r2777278993
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-bisect/package.nix b/pkgs/by-name/ni/nix-bisect/package.nix

i removed `finalAttrs` from `bms-to-osu` and `nix-bisect`
