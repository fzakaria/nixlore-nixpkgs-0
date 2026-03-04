From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparkle: re-init at 1.26.2
Date: Wed, 04 Mar 2026 01:32:47 +0000
Message-ID: <485640.rc2881336674@nixpkgs.nixlore.dev>
In-Reply-To: <485640.patch.6df884224bb7@nixpkgs.nixlore.dev>
References: <485640@nixpkgs.nixlore.dev> <485640.patch.6df884224bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485640#discussion_r2881336674
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sparkle/package.nix b/pkgs/by-name/sp/sparkle/package.nix

Set `fetcherVersion = 3` and update the hash.  There's no reason to keep using older versions for new packages.
