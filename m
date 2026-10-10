From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: containers of NixOS tests cannot ssh into another container
Date: Sat, 10 Oct 2026 02:23:51 +0000
Message-ID: <571668.c6092690012@nixpkgs.nixlore.dev>
In-Reply-To: <571668@nixpkgs.nixlore.dev>
References: <571668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571668#issuecomment-6092690012
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see you filed https://github.com/NixOS/nix/issues/16583 to see if we can fix it in 1).

I'm a little skeptical about if that's a good idea/feasible. 2) seems interesting. What happens if you try to use `--bind-ro=/nix/store:/nix/store:rootidmap`?
