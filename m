From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpiboot: relax platforms
Date: Tue, 08 Dec 2026 21:27:56 +0000
Message-ID: <599226.rc4847981442@nixpkgs.nixlore.dev>
In-Reply-To: <599226.patch.3649952363b0@nixpkgs.nixlore.dev>
References: <599226@nixpkgs.nixlore.dev> <599226.patch.3649952363b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599226#discussion_r4847981442
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpiboot/package.nix b/pkgs/by-name/rp/rpiboot/package.nix

What about marking it `lib.platforms.linux ++ lib.platforms.darwin`?
