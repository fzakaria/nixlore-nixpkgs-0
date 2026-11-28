From: "WeetHet" <WeetHet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix-run
Date: Sat, 28 Nov 2026 17:57:25 +0000
Message-ID: <594646.c7243417495@nixpkgs.nixlore.dev>
In-Reply-To: <594646@nixpkgs.nixlore.dev>
References: <594646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594646#issuecomment-7243417495
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toastal  do you think it’s better to patch this in nixpkgs or for me to do it in nix-run? 

I’m in the process of making a new release with some features like (nix-with-env) for a nix shell alternative so imho, let’s just patch it here

Also, I think we should drop the nix-support stuff that pulls in the whole closure by wrapping it into a `haskell.lib.compose.justStaticExecutables`

If you could spin up a PR with a deps relaxation and that I would greatly appreciate it
