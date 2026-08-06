From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Thu, 06 Aug 2026 14:18:30 +0000
Message-ID: <536489.rc3729566007@nixpkgs.nixlore.dev>
In-Reply-To: <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3729566007
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

Add `lib.recurseIntoAttrs` either here or inside `openscad-packages.nix` (both is okay).

Sorry, I forgot to submit the suggestion along with the review.

![Meme with title "Mail attachment..." featuring airline passengers left on a dangling airstair](https://images.meme-arsenal.com/f08e86b03517e07f33d9122f27322096.jpg)
