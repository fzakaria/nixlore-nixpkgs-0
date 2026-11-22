From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kmymoney
Date: Sun, 22 Nov 2026 13:31:11 +0000
Message-ID: <590671.c7079867177@nixpkgs.nixlore.dev>
In-Reply-To: <590671@nixpkgs.nixlore.dev>
References: <590671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590671#issuecomment-7079867177
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #590691 has now been merged into branch `master`. I can confirm that with that, KMyMoney builds and runs again (on `master`, from where the change will eventually propagate to `nixpkgs-unstable`, `nixos-unstable` and `release-26.11`.)

With #585515, the vulnerability-marking #584106 has been backported to 26.05, which ([for some few days](https://github.com/NixOS/nixpkgs/issues/567567)) is still supported, so I've now initiated that also PR #590691 be backported to 26.05: #591730
