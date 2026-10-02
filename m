From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vimPlugins: update on 2026-10-01
Date: Fri, 02 Oct 2026 22:00:45 +0000
Message-ID: <569290.c5962155990@nixpkgs.nixlore.dev>
In-Reply-To: <569290@nixpkgs.nixlore.dev>
References: <569290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569290#issuecomment-5962155990
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `vimPlugins.aider-nvim` fails because of https://github.com/NixOS/nixpkgs/issues/569596
- `vimPlugins.cmp-tabnine` & `vimPlugins.completion-tabnine` fail because DNS record for `update.tabnine.com` (which is the source for `tabnine`) disappeared (https://github.com/NixOS/nixpkgs/issues/569600)
- `vimPlugins.vim-gml` fails because the author deleted their account (https://github.com/NixOS/nixpkgs/pull/569599)
