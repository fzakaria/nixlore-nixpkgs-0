From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paseo: package size and failing daemon command
Date: Sun, 04 Oct 2026 15:58:09 +0000
Message-ID: <570078.c5981843513@nixpkgs.nixlore.dev>
In-Reply-To: <570078@nixpkgs.nixlore.dev>
References: <570078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570078#issuecomment-5981843513
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ll look into fixing the subcommand, but again this is following upstream’s nix stuff. https://github.com/getpaseo/paseo/blob/97083dd73634b6cf331b1b5e237bbf56bccd2cfd/nix/module.nix#L276

https://github.com/getpaseo/paseo/blob/97083dd73634b6cf331b1b5e237bbf56bccd2cfd/nix/package.nix#L133

The interface is the nix package, so it’s as stable as we make it.
