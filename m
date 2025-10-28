From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliases: remove old throwing lua and writers aliases
Date: Tue, 28 Oct 2025 14:56:40 +0000
Message-ID: <456468.rc2469904704@nixpkgs.nixlore.dev>
In-Reply-To: <456468.rc2469837037@nixpkgs.nixlore.dev>
References: <456468@nixpkgs.nixlore.dev> <456468.rc2469837037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456468#discussion_r2469904704
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/aliases.nix b/pkgs/development/cuda-modules/aliases.nix

Yes. They deleted all their aliases, but still kept the infrastructure for them. That indicates that they expect to add new aliases sooner than later - there is no need to rip out this infrastructure right now without replacement.
