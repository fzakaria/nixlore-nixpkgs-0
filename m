From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kiwix-serve: init module
Date: Tue, 03 Mar 2026 13:59:02 +0000
Message-ID: <496047.rc2878430269@nixpkgs.nixlore.dev>
In-Reply-To: <496047.patch.8c6fb9a75252@nixpkgs.nixlore.dev>
References: <496047@nixpkgs.nixlore.dev> <496047.patch.8c6fb9a75252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496047#discussion_r2878430269
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/kiwix-serve.nix b/nixos/modules/services/misc/kiwix-serve.nix

I wonder if it would actually make more sense for me to put this under `services/web-servers`, since its primary job is to serve ZIM files, which are generally static archives of websites?
