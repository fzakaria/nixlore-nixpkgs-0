From: "Eliot00" <Eliot00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goldfish: init at 18.11.51
Date: Sun, 15 Nov 2026 08:23:38 +0000
Message-ID: <576213.rc4577647093@nixpkgs.nixlore.dev>
In-Reply-To: <576213.rc4562159389@nixpkgs.nixlore.dev>
References: <576213@nixpkgs.nixlore.dev> <576213.rc4562159389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576213#discussion_r4577647093
X-GitHub-Login: Eliot00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldfish/package.nix b/pkgs/by-name/go/goldfish/package.nix

I tried, but it's too hacky to be worth it. xmake 3.1.1 in nixpkgs ships a built-in nix package manager: it detects NIX_BUILD_TOP and tries to install git via nix. Adding git gets past that, but then xmake f hangs indefinitely updating its package repositories.
