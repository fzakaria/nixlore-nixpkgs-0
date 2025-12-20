From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl: Not using /etc/
Date: Sat, 20 Dec 2025 11:31:29 +0000
Message-ID: <472492.c3677748999@nixpkgs.nixlore.dev>
In-Reply-To: <472492@nixpkgs.nixlore.dev>
References: <472492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472492#issuecomment-3677748999
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What are you trying to achieve with this global config? I'd like to understand your problem first. I also use another OpenSSL config, but only for a small amount of packages, where I'm totally ok with replacing the OpenSSL input with my overriden one and rebuilding them. A global `/etc/ssl/openssl.cnf` also does not work with e.g. different OpenSSL versions in parallel in the nix store, which should pick up different settings. I'd like to keep this config out of a global path if possible IMHO.
