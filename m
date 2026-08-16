From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slang-server: init at 0.2.10
Date: Sun, 16 Aug 2026 19:08:23 +0000
Message-ID: <551676.rc3792596956@nixpkgs.nixlore.dev>
In-Reply-To: <551676.rc3792540419@nixpkgs.nixlore.dev>
References: <551676@nixpkgs.nixlore.dev> <551676.rc3792540419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551676#discussion_r3792596956
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slang-server/package.nix b/pkgs/by-name/sl/slang-server/package.nix

I'm pretty sure the reason it didn't build on mac earlier was because of an error with mimalloc which I disabled. That being said I use linux (nixos! :) ), so its tougher to troubleshoot mac/arm builds.
