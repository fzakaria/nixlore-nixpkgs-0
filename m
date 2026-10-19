From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waypaper-engine: 3.1.1 -> 3.3.0
Date: Mon, 19 Oct 2026 05:47:37 +0000
Message-ID: <575821.rc4310695327@nixpkgs.nixlore.dev>
In-Reply-To: <575821.patch.061e92d7498d@nixpkgs.nixlore.dev>
References: <575821@nixpkgs.nixlore.dev> <575821.patch.061e92d7498d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575821#discussion_r4310695327
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waypaper-engine/package.nix b/pkgs/by-name/wa/waypaper-engine/package.nix

This should be removed. Seems like upstream fixed it and it's already included in this release. 

https://github.com/0bCdian/Waypaper-Engine/blob/3cb86d4776451eb879a0dc5c4b0b6a82d2a36265/src/hooks/useLiveWallpapers.ts#L41-L55
