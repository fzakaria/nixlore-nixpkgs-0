From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lycheeslicer: fix meta.mainProgram
Date: Sun, 16 Aug 2026 15:38:33 +0000
Message-ID: <497821.rc3792122766@nixpkgs.nixlore.dev>
In-Reply-To: <497821.rc3791774384@nixpkgs.nixlore.dev>
References: <497821@nixpkgs.nixlore.dev> <497821.rc3791774384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497821#discussion_r3792122766
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lycheeslicer/package.nix b/pkgs/by-name/ly/lycheeslicer/package.nix

gotta be honest i don't think i even noticed that when i made this, just off my brief look i actually cant even see it being used in the derivation, we appear to have been copying the upstream desktop file. 

ill make a fix tomorrow to not have that dead  makeDesktopItem.
