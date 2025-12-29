From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pyspread: fix, adopt, modernize
Date: Mon, 29 Dec 2025 23:40:44 +0000
Message-ID: <466075.rc2651946146@nixpkgs.nixlore.dev>
In-Reply-To: <466075.patch.dbeb746d5519@nixpkgs.nixlore.dev>
References: <466075@nixpkgs.nixlore.dev> <466075.patch.dbeb746d5519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466075#discussion_r2651946146
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyspread/package.nix b/pkgs/by-name/py/pyspread/package.nix

I think it would be worth moving `python3.pkgs` -> `python3Packages` since we are it
