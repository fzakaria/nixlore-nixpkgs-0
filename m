From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request to remove: Highscore
Date: Sat, 09 May 2026 22:35:48 +0000
Message-ID: <518423.c4413865078@nixpkgs.nixlore.dev>
In-Reply-To: <518423@nixpkgs.nixlore.dev>
References: <518423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518423#issuecomment-4413865078
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like dropping at this point is a little silly, if we have them here it means that the aforementioned packaging problems could be found/reported easier.

what if we just have an opt-in flag you have to accept, the same way that some licensing for other packages works? that way users would be mindful of issues and maybe prompted to report any issues.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/dy/dyalog/package.nix is one package i found that does this for license compliance, but we could just make a disclaimer type thing in the same way
