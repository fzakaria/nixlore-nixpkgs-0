From: "jc29994" <jc29994@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] everforest-gtk-theme: Expose variants options
Date: Wed, 30 Sep 2026 08:49:44 +0000
Message-ID: <512978.c5907643094@nixpkgs.nixlore.dev>
In-Reply-To: <512978@nixpkgs.nixlore.dev>
References: <512978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512978#issuecomment-5907643094
X-GitHub-Login: jc29994
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would lean towards leaving the options blank to keep it consistent with nightfox-, tokyonight- and gruvbox-gtk-theme which all don't have it. I think its reasonable to have the default behaviour of the package be the default operation of the install script without extra options. Both the Light and Dark variants will be installed, but the accent colour and size will only have the default.
