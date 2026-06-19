From: "aSapien" <aSapien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ly: v1.1.x fails to launch with error `etc/ly/setup.sh doesn't exist`
Date: Fri, 19 Jun 2026 20:38:12 +0000
Message-ID: <438679.c4754573289@nixpkgs.nixlore.dev>
In-Reply-To: <438679@nixpkgs.nixlore.dev>
References: <438679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438679#issuecomment-4754573289
X-GitHub-Login: aSapien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Vonfry @zacharyarnaise 

Hi folks, I'm willing to contribute a fix with some guidance.

Is it just adding a `setup.sh` file to the environment, similar to config.ini?

https://github.com/NixOS/nixpkgs/blob/90a1edc16c30bb1b461379ac851af043901add18/nixos/modules/services/display-managers/ly.nix#L163-L168
