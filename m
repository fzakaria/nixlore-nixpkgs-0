From: "LorenzBischof" <LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/umap: init
Date: Tue, 17 Feb 2026 21:36:43 +0000
Message-ID: <462231.c3917206194@nixpkgs.nixlore.dev>
In-Reply-To: <462231@nixpkgs.nixlore.dev>
References: <462231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462231#issuecomment-3917206194
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/compare/0d1dfe10c6abb55d0456fbb391dcb46491830946..adb3f7894dfb3931d4bb777290434acc91b649d1 This makes it possible to set `UMAP_CUSTOM_STATICS` and still keeps the collection in the build phase. I also noticed that the files are duplicated (with and without hash), so I deleted the unhashed variants.

I will probably still add `oidc.png` though, since that will be quite common among nixos users.
