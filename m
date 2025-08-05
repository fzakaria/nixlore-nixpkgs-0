From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake: split into multiple files using module system
Date: Tue, 05 Aug 2025 14:43:55 +0000
Message-ID: <431169.c3155524274@nixpkgs.nixlore.dev>
In-Reply-To: <431169@nixpkgs.nixlore.dev>
References: <431169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431169#issuecomment-3155524274
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing to note here--and this is kind of important--flake commands start by copying the entire tree to the store. So that sucks. And I would love some advice on how to avoid that during development. I looked into Determinate Nix because it does have an experimental lazy trees feature. And I wouldn't mind trying it out. But the provided NixOS module does a bit more than I would like it to do so I haven't added it. I'm not sure what would happen if I try to use the DetNix package without its NixOS module. @grahamc @edolstra.
