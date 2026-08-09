From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch-unwrapped: migrate from fastfetch.minimal
Date: Sun, 09 Aug 2026 15:22:52 +0000
Message-ID: <531869.c5232259981@nixpkgs.nixlore.dev>
In-Reply-To: <531869@nixpkgs.nixlore.dev>
References: <531869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531869#issuecomment-5232259981
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  This is what work for me:
  ```nix
  fastfetch = pkgs.fastfetch.override {
    enlightenmentSupport = false;
    flashfetchSupport = false;
    gnomeSupport = false;
    openclSupport = false;
    rpmSupport = false;
    sqliteSupport = false;
    x11Support = false;
    xfceSupport = false;
  };
  ```
