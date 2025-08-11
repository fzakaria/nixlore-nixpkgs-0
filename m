From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: add FHS support
Date: Mon, 11 Aug 2025 08:03:46 +0000
Message-ID: <431116.c3173671224@nixpkgs.nixlore.dev>
In-Reply-To: <431116@nixpkgs.nixlore.dev>
References: <431116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431116#issuecomment-3173671224
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But this isn't a Rider or Avalonia specific issue. If you are using Nix and you want to develop anything, no matter the language, you need to use a Nix shell. This goes for C#, Rust, Python, NodeJS, etc. This is what the nix shells are for. NixOS is not designed to shares libraries globally across packages, this does 

FHS is a hack, intended for apps that really need a common Linux filesystem layout and as I said I don't think it's a good idea to maintain this here for Jetbrains. I would suggest making a community repo and provide different nix shells for different usecases via Flake.

If multiple people really want to go ahead with this, we can do it but please consider that you will have to maintain this.
