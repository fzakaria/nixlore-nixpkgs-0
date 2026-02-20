From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.spectacle: remove useless parentheses
Date: Fri, 20 Feb 2026 16:11:00 +0000
Message-ID: <491386.c3935795365@nixpkgs.nixlore.dev>
In-Reply-To: <491386@nixpkgs.nixlore.dev>
References: <491386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491386#issuecomment-3935795365
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Could this work too?
```
  environment.systemPackages = with pkgs; [
    (kdePackages.spectacle.override { tesseractLanguages = [ "eng" "rus" ]; })
  ];
```
