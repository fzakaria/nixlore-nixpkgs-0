From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored OpenSSL libraries
Date: Mon, 05 Oct 2026 18:22:00 +0000
Message-ID: <570550.c6000495797@nixpkgs.nixlore.dev>
In-Reply-To: <570550@nixpkgs.nixlore.dev>
References: <570550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570550#issuecomment-6000495797
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > FWIW, the ruby library named openssl.so is [their bindings for OpenSSL](https://docs.ruby-lang.org/en/3.4/OpenSSL.html), and not OpenSSL.
> 
> Is this the same for the top-level ruby packages listed?

Yes, the “OpenSSL” gem is available in `rubyPackages` as it's one of the gems other gems can depend on, and also as a built-in gem to Ruby. I checked both a `ruby` package and a `rubyPackages.openssl` with `find [...] -iname '*ssl.so*` to double-check there wasn't anything else. Only the `openssl.so` for the OpenSSL native bindings
