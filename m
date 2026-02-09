From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onlyoffice-desktopeditors: fonts installed in the system not found
Date: Mon, 09 Feb 2026 05:16:42 +0000
Message-ID: <488518.c3869375978@nixpkgs.nixlore.dev>
In-Reply-To: <488518@nixpkgs.nixlore.dev>
References: <488518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488518#issuecomment-3869375978
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that onlyoffice doesn't parse symlinks when looking for fonts, so it's impossible for Nix to install them anywhere without a very ill-advised NixOS or home-manager module.

https://github.com/ONLYOFFICE/DocumentServer/issues/1859
