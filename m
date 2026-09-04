From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.notmuch-nvim: init at 0.4.0
Date: Fri, 04 Sep 2026 21:11:23 +0000
Message-ID: <559197.c5546495958@nixpkgs.nixlore.dev>
In-Reply-To: <559197@nixpkgs.nixlore.dev>
References: <559197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559197#issuecomment-5546495958
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Surprisingly I did not find plugins with optional values to use as reference implementation

Yes, we do not specify optional dependencies; that is the user's responsibility. Please move this back to `generated.nix`

Because for the user it is much easier to add dependencies to `home.packages` instead of looking into nixpkgs' source code to look for the correct argument to override

Perphaps we should update the docs to explain this?

P.S. You can resolve all my comments, I do not have a button
