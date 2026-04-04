From: "NicoWeio" <NicoWeio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma6: add qrca support for plasma-nm
Date: Sat, 04 Apr 2026 21:17:02 +0000
Message-ID: <506756.rc3036059239@nixpkgs.nixlore.dev>
In-Reply-To: <506756.rc3036056337@nixpkgs.nixlore.dev>
References: <506756@nixpkgs.nixlore.dev> <506756.rc3036056337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506756#discussion_r3036059239
X-GitHub-Login: NicoWeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix

Sure, but if we do it there, it's not part of `optionalPackages`, so `excludePackages` wouldn't work. Am I missing something? Is this not what we want?
