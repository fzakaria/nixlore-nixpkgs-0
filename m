From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliases: remove old throwing lua and writers aliases
Date: Tue, 28 Oct 2025 14:37:11 +0000
Message-ID: <456468.rc2469834238@nixpkgs.nixlore.dev>
In-Reply-To: <456468.patch.aeea2cf596aa@nixpkgs.nixlore.dev>
References: <456468@nixpkgs.nixlore.dev> <456468.patch.aeea2cf596aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456468#discussion_r2469834238
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/aliases.nix b/pkgs/development/lua-modules/aliases.nix

There is a reference in 'pkgs/development/interpreters/lua-5/default.nix` to this file, which needs to be removed, I think.
