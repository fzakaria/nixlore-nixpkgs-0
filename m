From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim[-unwrapped]: 0.11.6 -> 0.12.0
Date: Sun, 29 Mar 2026 21:54:19 +0000
Message-ID: <504078.rc3006826080@nixpkgs.nixlore.dev>
In-Reply-To: <504078.patch.f9938b2b1a1a@nixpkgs.nixlore.dev>
References: <504078@nixpkgs.nixlore.dev> <504078.patch.f9938b2b1a1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504078#discussion_r3006826080
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix

Let's move this into a thread. The first line does `require("sg.request").start()` and then the stacktrace mentions `sg.request`, so I guess this is the reason
