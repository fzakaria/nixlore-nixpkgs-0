From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome: Stopped rendering CJK characters
Date: Sat, 22 Nov 2025 05:11:41 +0000
Message-ID: <463615.c3565669521@nixpkgs.nixlore.dev>
In-Reply-To: <463615@nixpkgs.nixlore.dev>
References: <463615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463615#issuecomment-3565669521
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run chrome 142.0.7444.134 with a clean `--user-data-dir=`, this is the default setting
https://github.com/user-attachments/assets/80728865-645f-4cfc-96f8-eb14ffd7a45b

All font related config I have is
```nix
    fonts = {
      fontDir.enable = true;
      enableGhostscriptFonts = true;
      packages = [ <bunch of programming/nerdfont/cjk fonts here> ];
    };
```
Maybe you could also try `fc-cache -rf`, or maybe newer version of chrome https://github.com/nix-community/browser-previews
