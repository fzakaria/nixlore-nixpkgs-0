From: "activexray" <activexray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supernovas: init at 1.5.0
Date: Sun, 31 Aug 2025 21:27:15 +0000
Message-ID: <437400.c3240426440@nixpkgs.nixlore.dev>
In-Reply-To: <437400@nixpkgs.nixlore.dev>
References: <437400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437400#issuecomment-3240426440
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to rewrite the build system for this library in cmake, which will make it quite a bit easier to consume (not just for nix, but for other packagers). That'll take a bit to land, so if you don't mind checking out #438803 @Iamanaws as that'll be an optional dep for this in the meantime, I'd appreciate it.
