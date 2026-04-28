From: "JustinKnueppel" <JustinKnueppel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsi686Linux.openldap: test checks won't let it compile on x86_64
Date: Tue, 28 Apr 2026 14:36:57 +0000
Message-ID: <514113.c4336280713@nixpkgs.nixlore.dev>
In-Reply-To: <514113@nixpkgs.nixlore.dev>
References: <514113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514113#issuecomment-4336280713
X-GitHub-Login: JustinKnueppel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to add `test017-syncreplication-refresh` to the list of flaky tests [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/op/openldap/package.nix#L121)? I'm getting the same build error but I can't rebuild my system with a generic `doCheck = false` overrideAttrs as I run out of memory due to the large number of packages that depend on openldap
