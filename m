From: "LorenzBischof" <LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/umap: init
Date: Wed, 18 Feb 2026 22:49:31 +0000
Message-ID: <462231.c3923614220@nixpkgs.nixlore.dev>
In-Reply-To: <462231@nixpkgs.nixlore.dev>
References: <462231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462231#issuecomment-3923614220
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/compare/adb3f7894dfb3931d4bb777290434acc91b649d1..b49b89b8db4553732a2202db62f1bddd1ccb5b86

I added `extraConfig`, because umap does not support loading all configuration from environment variables in https://github.com/umap-project/umap/blob/master/umap/settings/base.py (e.g. `SOCIAL_AUTH_OIDC_SECRET`). I also thought about adding `services.umap.settingsFile`, but I think the correct solution is to create an upstream PR to add the missing environment variable support.
