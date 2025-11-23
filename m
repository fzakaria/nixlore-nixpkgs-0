From: "ikrsx" <ikrsx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: function 'anonymous lambda' called with unexpected argument 'minimal'
Date: Sun, 23 Nov 2025 09:59:26 +0000
Message-ID: <464204.c3567739461@nixpkgs.nixlore.dev>
In-Reply-To: <464204@nixpkgs.nixlore.dev>
References: <464204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464204#issuecomment-3567739461
X-GitHub-Login: ikrsx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If nixos-rebuild works, this is probably an issue with your home manager configuration, which is better suited on their bugtracker.

Well, I didn't made any kind of changes to my home manager configuration all i did was, update my flake.lock file using ```sudo nix flake update``` command, rebuilt the system which was successful but rebuilding my home manager showed this error, everything worked fine until I updated my flake.lock file today.
