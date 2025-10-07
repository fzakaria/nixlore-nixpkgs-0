From: "ZainKergaye" <ZainKergaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus-prime-lite-dark: init at 24.1std.0.1077
Date: Tue, 07 Oct 2025 20:53:14 +0000
Message-ID: <448668.c3378685199@nixpkgs.nixlore.dev>
In-Reply-To: <448668@nixpkgs.nixlore.dev>
References: <448668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448668#issuecomment-3378685199
X-GitHub-Login: ZainKergaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
  quartusDarkStylesheet = fetchFromGitHub {
    owner = "sandervanthul";
    repo = "quartus-stylesheet-dark";
    rev = "87342034bb4ec1efedf6e2664ab98a4a396bda66";
    hash = "sha256-XQguSj0NbT5p3yxRnB/XYptw143c3eaVXv2lZixKVq0=";
  };

  desktopItem = makeDesktopItem {
    name = "quartus-prime-lite-dark";
    exec = "quartus -stylesheet=${quartusDarkStylesheet}/quartus_stylesheet_dark.qss";
    icon = "quartus";
    desktopName = "Quartus dark";
    genericName = "Quartus Prime dark";
    categories = [ "Development" ];
  };

```

This is really what I just wanted to add tbh. Lmk what you think
