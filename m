From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-{,jre-}bin-26: init at 26.0.1
Date: Thu, 30 Apr 2026 13:59:55 +0000
Message-ID: <506356.c4353085061@nixpkgs.nixlore.dev>
In-Reply-To: <506356@nixpkgs.nixlore.dev>
References: <506356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506356#issuecomment-4353085061
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I tried adding both of those attrs to `pkgs/development/compilers/temurin-bin/jdk-linux-base.nix` and things still build and `java -version` works.  Since it's a mass-rebuild, perhaps I'll fold those changes into my #484741 ?
