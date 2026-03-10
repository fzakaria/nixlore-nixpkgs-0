From: "KunyaKud" <KunyaKud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrus: update dependecies, set mainProgram
Date: Tue, 10 Mar 2026 20:39:04 +0000
Message-ID: <462517.rc2914344211@nixpkgs.nixlore.dev>
In-Reply-To: <462517.patch.7d4d58319918@nixpkgs.nixlore.dev>
References: <462517@nixpkgs.nixlore.dev> <462517.patch.7d4d58319918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462517#discussion_r2914344211
X-GitHub-Login: KunyaKud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydrus/package.nix b/pkgs/by-name/hy/hydrus/package.nix

I recommend adding `qt6.qtmultimedia` to `buildInputs` to support the new (as of v661) media player (QtMediaPlayer).
