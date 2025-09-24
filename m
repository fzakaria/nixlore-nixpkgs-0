From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add xwayland-satellite option
Date: Wed, 24 Sep 2025 12:31:15 +0000
Message-ID: <442948.r3262669087@nixpkgs.nixlore.dev>
In-Reply-To: <442948@nixpkgs.nixlore.dev>
References: <442948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442948#pullrequestreview-3262669087
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is simply redundant, as all it does is adding the package to `environment.systemPackages`. There's no need for extra abstraction. Users can perfectly do `environment.systemPackages = [ pkgs.xwayland-sattelite ];` fine.
