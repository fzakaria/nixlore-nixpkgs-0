From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] crosswords: Unset `XDG_DATA_DIRS`
Date: Tue, 03 Mar 2026 21:36:49 +0000
Message-ID: <496187.rc2880604816@nixpkgs.nixlore.dev>
In-Reply-To: <496187.rc2878144135@nixpkgs.nixlore.dev>
References: <496187@nixpkgs.nixlore.dev> <496187.rc2878144135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496187#discussion_r2880604816
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crosswords/package.nix b/pkgs/by-name/cr/crosswords/package.nix

Could you please add some context? Why would you rather do this in `preFixup` than in `postInstall`? And are you sure the other executables will work with no `XDG_DATA_DIRS`?
