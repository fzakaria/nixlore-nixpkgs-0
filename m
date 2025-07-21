From: "Verity-Freedom" <Verity-Freedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: My program still stuck at 0% after all the work and here's why (NixOs)
Date: Mon, 21 Jul 2025 13:04:14 +0000
Message-ID: <427078.c3096716029@nixpkgs.nixlore.dev>
In-Reply-To: <427078@nixpkgs.nixlore.dev>
References: <427078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427078#issuecomment-3096716029
X-GitHub-Login: Verity-Freedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Presumably, Mint version doesn't need LD_LIBRARY_PATH at all?
> 
> But yeah, this should be run under `strace` to figure out what goes wrong.

This whole idea came to me when my friend couldn't get this program to run on arch. That was when ld_library_path was first added. Therefore, it is not only about mint, it is about the determinism of execution on distributions that may not have the necessary dependencies, Mint does not apply to them, but some others may. I decided that in order to absolutize the philosophy I should try to do it under nix one way or another, and I couldn't. If you all find this a real bug thank you very much. I'm even thinking about donating to fix it. Because I don't know if it's a bug or if it was done on purpose a long time ago as part of the Nix philosophy, If this is so then I disagree. Or if it's still a mistake on my part... I'll wait for something. IPFS is an eternal cloud so it ALWAYS be the way it is under this link.
