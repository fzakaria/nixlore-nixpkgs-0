From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashy-ui: 3.1.1-unstable-2024-07-14 -> 3.1.1-unstable-2025-09-12
Date: Sat, 13 Sep 2025 00:23:42 +0000
Message-ID: <442399.c3287236441@nixpkgs.nixlore.dev>
In-Reply-To: <442399@nixpkgs.nixlore.dev>
References: <442399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442399#issuecomment-3287236441
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Overall LGTM. Just confirming, have you tested that it builds and functions as expected with custom settings, or have you just updated the version and verified that it builds correctly with the default config?

Both actually.  Sorry, I should've put that into the PR body. 
I tried running the clean build from nixpkgs using `static-web-server --host 0.0.0.0 --port 8080 --root ./result/` and I have a custom config in my personal setup: https://github.com/pedorich-n/home-server-nixos/blob/3af6c8aa41bddaff043b3fec4d3ce6cf48703b69/machines/geekomA5/modules/system/services/dashy/_dashy-static.nix#L175
