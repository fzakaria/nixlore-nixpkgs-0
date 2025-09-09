From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Tue, 09 Sep 2025 02:32:35 +0000
Message-ID: <431820.c3268642739@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3268642739
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re sidenote RPATH lookup, there are a few little solution about

Guix
https://guix.gnu.org/en/blog/2021/taming-the-stat-storm-with-a-loader-cache/
#207061

Also a cute little tool
https://github.com/fzakaria/nix-harden-needed


NixOS/patchelf#357
