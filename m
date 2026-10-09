From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agda: make infrastructure aware of Mikan
Date: Fri, 09 Oct 2026 10:02:54 +0000
Message-ID: <572074.rc4228934663@nixpkgs.nixlore.dev>
In-Reply-To: <572074.patch.f664337713e7@nixpkgs.nixlore.dev>
References: <572074@nixpkgs.nixlore.dev> <572074.patch.f664337713e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572074#discussion_r4228934663
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -45,6 +49,7 @@ let
>      }:

Thoughts on having an `extraFlags` argument here instead and configuring the `defaultsFile` downstream instead of switching on the executable name. The compiler part can just be switched off with `ghc = null`
