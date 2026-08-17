From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] chickenPackages_6: init at 6.0.0
Date: Mon, 17 Aug 2026 12:25:23 +0000
Message-ID: <552047.c5316003174@nixpkgs.nixlore.dev>
In-Reply-To: <552047@nixpkgs.nixlore.dev>
References: <552047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552047#issuecomment-5316003174
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The new tree is a copy of pkgs/development/compilers/chicken/5/ -- the same shape as the existing 4-vs-5 split

I wasn't around for 4->5, bit I would personally have tried to do this without duplicating code as much as possible (e.g. a common chicken.nix).  Maybe you tried that and it didn't work out, but based on how short "a diff between the original CHICKEN 5 and and my 6 directories" is, it feels like it might be a reasonable option.

@nagy I see you did the same in yours, but perhaps yours differs more?
