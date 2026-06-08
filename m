From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-require-check-hook: remove `$out` from `rtp`
Date: Mon, 08 Jun 2026 20:15:34 +0000
Message-ID: <529637.rc3376080326@nixpkgs.nixlore.dev>
In-Reply-To: <529637.rc3376053683@nixpkgs.nixlore.dev>
References: <529637@nixpkgs.nixlore.dev> <529637.rc3376053683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529637#discussion_r3376080326
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/hooks/neovim-require-check-hook.sh b/pkgs/applications/editors/vim/plugins/hooks/neovim-require-check-hook.sh

Sorry, I should have been more clear in the commit message: it's packages that depend on `blink.lib`to load rust libraries, like the latest versions of blink.cmp and blink.pairs, that fail the require check.
