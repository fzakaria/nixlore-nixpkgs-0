From: "vertigo-red" <vertigo-red@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: cursor theme is not passed through to steam
Date: Wed, 03 Sep 2025 18:31:04 +0000
Message-ID: <437281.c3250319588@nixpkgs.nixlore.dev>
In-Reply-To: <437281@nixpkgs.nixlore.dev>
References: <437281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437281#issuecomment-3250319588
X-GitHub-Login: vertigo-red
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me workaround is `programs.steam = {
  enable = true;
  extraPackages = with pkgs; [
  kdePackages.breeze # or adwaita
  ];
  };`
From what I see maintainers start to move proprietary software if possible inside FHS environments. Perhaps, problem with FHS use implementation in nixos?
