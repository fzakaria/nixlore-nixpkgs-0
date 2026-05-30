From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-{,jre-}bin-26: init at 26.0.1
Date: Sat, 30 May 2026 11:36:07 +0000
Message-ID: <506356.rc3328682667@nixpkgs.nixlore.dev>
In-Reply-To: <506356.patch.243558acc5c9@nixpkgs.nixlore.dev>
References: <506356@nixpkgs.nixlore.dev> <506356.patch.243558acc5c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506356#discussion_r3328682667
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin-bin/jdk-darwin.nix b/pkgs/development/compilers/temurin-bin/jdk-darwin.nix

I'm trying to come up with a better name for this, something that makes it clear that we'd like it to be applied to all versions eventually, and new versions for sure.  Maybe something like `modernizeDerivation` or `withModernDrvAttrs`?
