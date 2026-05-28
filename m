From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Thu, 28 May 2026 09:17:21 +0000
Message-ID: <512018.rc3316659028@nixpkgs.nixlore.dev>
In-Reply-To: <512018.rc3315950361@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev> <512018.rc3315950361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#discussion_r3316659028
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix

I think this was just my LSP reporting it as unused. I can pull it in a dedicated commit, or drop it. Just a drive-by cleanup of an unused var, basically.
