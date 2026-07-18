From: "minegameYTB" <minegameYTB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Sat, 18 Jul 2026 15:38:12 +0000
Message-ID: <537215.c5011846928@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-5011846928
X-GitHub-Login: minegameYTB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh... that's complicated if Claude Desktop gets updated often...
I think on the Discord side, there's a Python script that prevents it from updating outside of nixpkgs.

small edit: it's this part of the nix expression of discord who disable auto-update: https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/applications/networking/instant-messengers/discord/linux.nix#L164
