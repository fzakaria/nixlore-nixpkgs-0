From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-plugins: init at 0.2.3
Date: Sun, 21 Sep 2025 21:51:39 +0000
Message-ID: <443828.c3316285710@nixpkgs.nixlore.dev>
In-Reply-To: <443828@nixpkgs.nixlore.dev>
References: <443828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443828#issuecomment-3316285710
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding yourself to the maintainer-list.nix should be done in a separate commit.

Done.

> Maybe see if it works without that as well.

It seems to work.

> Also, do you know how perl is being used? nativeBuildInputs is for dependencies only used for the build and buildInputs is for dependencies that are also used at runtime. We should try to get this right.

I think it is only used at build-time - I tested a few things regarding this but I'm not completely sure either because of my lack of Nix knowledge.
