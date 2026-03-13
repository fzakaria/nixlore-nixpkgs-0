From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: use a file again, just be smarter about it
Date: Fri, 13 Mar 2026 11:40:47 +0000
Message-ID: <499206.c4054497453@nixpkgs.nixlore.dev>
In-Reply-To: <499206@nixpkgs.nixlore.dev>
References: <499206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499206#issuecomment-4054497453
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the fast implementation, however, this change breaks the qbittorrent tests. More specifically switching from a non declarative setup to a declarative one doesn't work. Additionally interactive changes are also not overridden by the config after reboot. So somehow the configFile is not applied correctly. Any idea why?
