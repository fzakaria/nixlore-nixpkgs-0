From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: more discoverability for plugin type option
Date: Tue, 18 Aug 2026 07:14:33 +0000
Message-ID: <552442.c5324869145@nixpkgs.nixlore.dev>
In-Reply-To: <552442@nixpkgs.nixlore.dev>
References: <552442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552442#issuecomment-5324869145
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for looking into this. 

The files currently modified are not used to generate documentation. What could be more impactful is detail more how `type` can be used in doc/languages-frameworks/neovim.section.md.

Also at some point I wanted to update the comments to match the "nixdoc" format (or whatever it's called). 
It wouldn't make a change in nixpkgs (yet) but seems like noogle would be able to pick up the doc, compare for instance 
https://noogle.dev/f/pkgs/wrapNeovimUnstable/ with https://noogle.dev/f/lib/mapAttrs/ (ie. `wrapNeovimUnstable` should be documented more like `mapAttrs`)
