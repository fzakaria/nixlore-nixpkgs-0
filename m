From: "LucaFulchir" <LucaFulchir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkycap: init at v26.9.6
Date: Thu, 10 Sep 2026 09:55:56 +0000
Message-ID: <558841.c5616698962@nixpkgs.nixlore.dev>
In-Reply-To: <558841@nixpkgs.nixlore.dev>
References: <558841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558841#issuecomment-5616698962
X-GitHub-Login: LucaFulchir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* updated to 26.9.6
* confirmed with the author that `codefloe` is correct, made sure his site points to the new repo
* `codefloe` had javascript checks on tarball downloads, they now have a small unauthenticated download budget and nixpkgs works.
* tinymist is now `0.15.8` while the bundled one is `0.15.2`, manual testing does not show differences or problems.

It seems also that mac is now half-supported, the author generates the .dmg but does not test it. I don't know if I should change the supported platforms without testing.
