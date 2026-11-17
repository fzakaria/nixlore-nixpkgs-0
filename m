From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-ide: 2.6.0 -> 2.7.0
Date: Tue, 17 Nov 2026 09:37:24 +0000
Message-ID: <587595.c6944284191@nixpkgs.nixlore.dev>
In-Reply-To: <587595@nixpkgs.nixlore.dev>
References: <587595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587595#issuecomment-6944284191
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I’m using regular `antigravity-ide`, but I checked and I do have `nix-ld` enabled, that probably explains why the downloaded `~/.gemini/bin/agy` works for me.

Could you try `antigravity-ide-fhs`? Its environment supplies the loader and libraries that `agy` needs.

I'm guessing we want this to work instantly with `antigravity-ide` normally right? If that's the case I will try and patch it here.
