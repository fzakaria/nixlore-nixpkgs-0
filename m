From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: more discoverability for plugin type option
Date: Tue, 18 Aug 2026 00:17:33 +0000
Message-ID: <552442.r4955766596@nixpkgs.nixlore.dev>
In-Reply-To: <552442@nixpkgs.nixlore.dev>
References: <552442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552442#pullrequestreview-4955766596
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `plugins` description says configuration is placed in `init.vim`, but `type = "lua"` configuration enters generated `init.lua`. We could also update that description to say placement depends on `type`.
