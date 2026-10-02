From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix.libs.nix-perl-bindings
Date: Fri, 02 Oct 2026 12:50:37 +0000
Message-ID: <569040.c5952730250@nixpkgs.nixlore.dev>
In-Reply-To: <569040@nixpkgs.nixlore.dev>
References: <569040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569040#issuecomment-5952730250
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been idly bisecting this but keep running into situations where bad revs are parents of good ones, or the same commit seems both good and bad. Might be some nondeterminism in the failure? I guess someone should look at the actual test :)
