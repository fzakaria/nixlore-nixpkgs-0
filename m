From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Tue, 22 Sep 2026 01:08:09 +0000
Message-ID: <565635.rc4067695898@nixpkgs.nixlore.dev>
In-Reply-To: <565635.rc4067650104@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev> <565635.rc4067650104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#discussion_r4067695898
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix

Yes, this is what's puzzling me right now, and is the only thing preventing your first suggestion above from being obviously correct. Removing it doesn't seem to break anything, so I guess let's try it and see who screams?
