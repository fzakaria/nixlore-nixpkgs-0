From: "andreszb" <andreszb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-ide: init at 1.4.200
Date: Tue, 29 Sep 2026 05:15:36 +0000
Message-ID: <556070.rc4129868806@nixpkgs.nixlore.dev>
In-Reply-To: <556070.patch.29c33ee8d812@nixpkgs.nixlore.dev>
References: <556070@nixpkgs.nixlore.dev> <556070.patch.29c33ee8d812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556070#discussion_r4129868806
X-GitHub-Login: andreszb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca-ide/package.nix b/pkgs/by-name/or/orca-ide/package.nix

wrapType2 is only wrapping the GUI. Need to also expose the CLI tool 'orca'.
