From: "ssnoer" <ssnoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher-theme-oreui: init at 1.0
Date: Thu, 18 Jun 2026 15:35:06 +0000
Message-ID: <532960.c4743595242@nixpkgs.nixlore.dev>
In-Reply-To: <532960@nixpkgs.nixlore.dev>
References: <532960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532960#issuecomment-4743595242
X-GitHub-Login: ssnoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the themes are just installed into `out/`, but not discovered by PrismLaucher, and I am not sure how to best fix this.
1. You could just symlink the folders into `$HOME/.local/share/PrismLauncher/themes` and `$HOME/.local/share/PrismLauncher/iconthemes` - but can you do that in nixpkgs?
2. Do number 1 but with a module - is that more correct?
3. Patch PrismLauncher to look in all XDG_DATA_DIRS - more work potentially?
