From: "SirYwell" <SirYwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-{,jre-}bin-26: init at 26.0.1
Date: Thu, 30 Apr 2026 17:28:18 +0000
Message-ID: <506356.c4354661418@nixpkgs.nixlore.dev>
In-Reply-To: <506356@nixpkgs.nixlore.dev>
References: <506356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506356#issuecomment-4354661418
X-GitHub-Login: SirYwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, I tried adding both of those attrs to `pkgs/development/compilers/temurin-bin/jdk-linux-base.nix` and things still build and `java -version` works. Since it's a mass-rebuild, perhaps I'll fold those changes into my #484741 ?

I'm fine with that as well, I'd just like to have a Java 26 JDK available soon as openjdk mainline already requires Java 26 as a boot jdk, which makes openjdk work rather annoying.
