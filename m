From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: more discoverability for plugin type option
Date: Wed, 19 Aug 2026 08:36:25 +0000
Message-ID: <552442.c5339612590@nixpkgs.nixlore.dev>
In-Reply-To: <552442@nixpkgs.nixlore.dev>
References: <552442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552442#issuecomment-5339612590
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mattpolzin thanks for trying. 

As @khaneliman says, having the doc in all-packages.nix is not great. 
I would say move it to wrapper.nix, dunno what others think but I am ok with doc over there being duplicated (plain comments + nixdoc style) or even just nixdoc ? I dont think it's going to change soon and if we are aware we can pay attention when updating the doc. Hopefully some nixpkgs update will pick up that doc sooner or later.


Just to prove I tried https://github.com/nix-community/nixdoc/issues/137 and then courageously decided to back off from that quest.
