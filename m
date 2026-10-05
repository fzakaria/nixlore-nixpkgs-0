From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: detect systemd-run version
Date: Mon, 05 Oct 2026 08:16:07 +0000
Message-ID: <569087.c5990685667@nixpkgs.nixlore.dev>
In-Reply-To: <569087@nixpkgs.nixlore.dev>
References: <569087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569087#issuecomment-5990685667
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have run into this same issue but cannot patch it as in order to update systemd I need to rebuild, quite the catch 22. Any advice would be greatly appreciated 🙏

As long you have a recent enough nixpkgs lock that includes a newer `nixos-rebuild-ng` it should work. `nixos-rebuild-ng` detects if a newer version is in the `nixosConfigurations.<hostname>` closure and switches to it before running.
