From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] electron-{source,bin,chromedriver}: updates, electron-source_39: fix build
Date: Fri, 14 Nov 2025 23:33:31 +0000
Message-ID: <460922.c3535046652@nixpkgs.nixlore.dev>
In-Reply-To: <460922@nixpkgs.nixlore.dev>
References: <460922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460922#issuecomment-3535046652
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How are you planning to fix the build of electron_39? It is broken, because an outdated gclient2nix / NIX_PATH was used when running the update script (it must include https://github.com/NixOS/nixpkgs/commit/4dc9b83879ce51e180f37acb8e78ededdbf72798).
