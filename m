From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome: Stopped rendering CJK characters
Date: Sun, 23 Nov 2025 07:39:09 +0000
Message-ID: <463615.c3567585581@nixpkgs.nixlore.dev>
In-Reply-To: <463615@nixpkgs.nixlore.dev>
References: <463615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463615#issuecomment-3567585581
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mind sharing your entire font field from your configuration though? I'd like to test it.

I have these plus a few non-public custom fonts

`with pkgs; [ corefonts ibm-plex inconsolata noto-fonts noto-fonts-cjk-sans office-code-pro powerline-fonts siji source-code-pro source-sans-pro unifont wqy_microhei wqy_zenhei ] ++ (with nerd-fonts; [ _3270 droid-sans-mono fira-code fira-mono hack iosevka jetbrains-mono monoid mononoki noto overpass ubuntu-mono ]);`
