From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: update on 2026-02-04
Date: Wed, 04 Feb 2026 21:13:58 +0000
Message-ID: <486991.c3849776104@nixpkgs.nixlore.dev>
In-Reply-To: <486991@nixpkgs.nixlore.dev>
References: <486991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486991#issuecomment-3849776104
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Building help tags
       > Error detected while processing command line:
       > E154: Duplicate tag "Mkdnflow.nvim" in file /nix/store/2bdhm6gbg63zzng0q38d3s81k3sxq8iw-vimplugin-mkdnflow.nvim-2.7.1-unstable-2026-02-04/./doc/mkdnflow.txtFailed to build help tags!

Alright, 2 were missing a new dependency apparently.
