From: "r-k-b" <r-k-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtwebengine: mark vulnerable
Date: Mon, 01 Sep 2025 02:20:07 +0000
Message-ID: <435067.c3240678504@nixpkgs.nixlore.dev>
In-Reply-To: <435067@nixpkgs.nixlore.dev>
References: <435067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435067#issuecomment-3240678504
X-GitHub-Login: r-k-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How can I find the package that is causing the breakage for me?

I found https://github.com/utdemir/nix-tree to be useful for this; with default settings, a search for 'qtwebengine' revealed Notepadqq.
