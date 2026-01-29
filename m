From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh: fails to build with dynamic dhcp hostname
Date: Thu, 29 Jan 2026 03:28:22 +0000
Message-ID: <484623.c3815257781@nixpkgs.nixlore.dev>
In-Reply-To: <484623@nixpkgs.nixlore.dev>
References: <484623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484623#issuecomment-3815257781
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that should be done dynamic via hostname in runtime eval. not fixed at build-time, thanks for your quick response! 

I will take a look how others (bash, fish, starship, ... ) solved this in nix and make a PR as proposal.
