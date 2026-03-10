From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thruster: init at 0.1.19
Date: Tue, 10 Mar 2026 14:43:21 +0000
Message-ID: <488532.rc2912285675@nixpkgs.nixlore.dev>
In-Reply-To: <488532.rc2902578985@nixpkgs.nixlore.dev>
References: <488532@nixpkgs.nixlore.dev> <488532.rc2902578985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488532#discussion_r2912285675
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thruster/package.nix b/pkgs/by-name/th/thruster/package.nix

Hm, for me this works fine (both using `buildGo126Module` and `buildGoModule` without any override). Please rebase onto current master and try again
