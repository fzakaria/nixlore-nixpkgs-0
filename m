From: "jspiers" <jspiers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rclone: can't build on x86_64-darwin
Date: Mon, 01 Sep 2025 15:37:55 +0000
Message-ID: <437470.c3242768284@nixpkgs.nixlore.dev>
In-Reply-To: <437470@nixpkgs.nixlore.dev>
References: <437470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437470#issuecomment-3242768284
X-GitHub-Login: jspiers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came here to report the same bug.
My `nix-shell -p nix-info --run "nix-info -m"` output:

- system: `"x86_64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.3`
 - nixpkgs: `/nix/store/677294ikmqnfczx1bn7ska9ca0c82y2d-source`
