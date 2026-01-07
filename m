From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-unwrapped: enable strictDeps
Date: Wed, 07 Jan 2026 21:03:29 +0000
Message-ID: <477782.rc2670068214@nixpkgs.nixlore.dev>
In-Reply-To: <477782.patch.b836497f2e93@nixpkgs.nixlore.dev>
References: <477782@nixpkgs.nixlore.dev> <477782.patch.b836497f2e93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477782#discussion_r2670068214
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix

Try adding `gettext` here for darwin. It fixed the build for me. 

Can probably `lib.optionals` it on platform.
