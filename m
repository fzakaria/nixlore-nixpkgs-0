From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-librespot: 0.9.0 -> 0.10.3
Date: Tue, 13 Oct 2026 13:21:27 +0000
Message-ID: <548552.c6146516245@nixpkgs.nixlore.dev>
In-Reply-To: <548552@nixpkgs.nixlore.dev>
References: <548552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548552#issuecomment-6146516245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ymmv, but I upgraded go-librespot to 0.10.3 on my system with music assistant and spotify connect is still working fine
> 
> Perhaps this can be upgraded after all, if we dare to have a different version than music assistant? @SuperSandro2000

Since I cannot really test it, I think I am going to add a version check like we have for airplay-cli https://github.com/NixOS/nixpkgs/blob/1b32dbf881ef39807de4692fce38b353238b7df3/pkgs/by-name/mu/music-assistant/package.nix#L143-L147
