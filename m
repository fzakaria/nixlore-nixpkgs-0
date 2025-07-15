From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fabric-servers: init at 1.14-1.21.7
Date: Tue, 15 Jul 2025 06:16:36 +0000
Message-ID: <425221.rc2206495283@nixpkgs.nixlore.dev>
In-Reply-To: <425221@nixpkgs.nixlore.dev>
References: <425221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425221#discussion_r2206495283
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fabric-servers/default.nix b/pkgs/games/fabric-servers/default.nix

Is this supposed to be a set of packages? Also, since you're not submitting it to `by-name`, you should expose it in `top-level/all-packages.nix`
