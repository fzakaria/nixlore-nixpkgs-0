From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agda: make infrastructure aware of Mikan
Date: Fri, 09 Oct 2026 10:12:33 +0000
Message-ID: <572074.rc4229010743@nixpkgs.nixlore.dev>
In-Reply-To: <572074.rc4228934663@nixpkgs.nixlore.dev>
References: <572074@nixpkgs.nixlore.dev> <572074.rc4228934663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572074#discussion_r4229010743
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -45,6 +49,7 @@ let
>      }:

The point of this PR is to avoid having to tweak the wrapper downstream when using Mikan, so I don't want to do that. `extraFlags` is a good idea regardless, so I'll add that.
