From: "dontlookherepls" <dontlookherepls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: cursor theme is not passed through to steam
Date: Tue, 14 Jul 2026 07:00:54 +0000
Message-ID: <437281.c4966270120@nixpkgs.nixlore.dev>
In-Reply-To: <437281@nixpkgs.nixlore.dev>
References: <437281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437281#issuecomment-4966270120
X-GitHub-Login: dontlookherepls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
  programs.steam = {
      enable = true;
      extraPackages = with pkgs; [ everforest-cursors ];
      extest.enable = true;
  };

```
