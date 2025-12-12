From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slimevr-server: init
Date: Fri, 12 Dec 2025 19:53:18 +0000
Message-ID: <466042.c3647929510@nixpkgs.nixlore.dev>
In-Reply-To: <466042@nixpkgs.nixlore.dev>
References: <466042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466042#issuecomment-3647929510
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ImUrX If the config file attempts to write to itself and is not living in the immutable Nix store, then it is stateful and not very nix friendly since it cannot be hardcoded in any way without making a custom script/wrapper or code that overwrites what the program did, which I don't want to write, hence why I am keeping it as defaults.
