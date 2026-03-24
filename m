From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockbench: 5.0.7 -> 5.1.1
Date: Tue, 24 Mar 2026 20:58:48 +0000
Message-ID: <503128.c4121319943@nixpkgs.nixlore.dev>
In-Reply-To: <503128@nixpkgs.nixlore.dev>
References: <503128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503128#issuecomment-4121319943
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package seems to think we're trying to open the `app.asar` file as a blockbench project upon launch.

See: https://github.com/JannisX11/blockbench/commit/641e6549d09e3b659ede0b8a77bdee1b0e4afa65
