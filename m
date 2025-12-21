From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl: Not using /etc/
Date: Sun, 21 Dec 2025 19:19:46 +0000
Message-ID: <472492.c3679312109@nixpkgs.nixlore.dev>
In-Reply-To: <472492@nixpkgs.nixlore.dev>
References: <472492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472492#issuecomment-3679312109
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A global `/etc/ssl/openssl.cnf` also does not work with e.g. different OpenSSL versions in parallel in the nix store, which should pick up different settings.

That's a good point.

Though is it really the case that settings for a newer OpenSSL would break older ones (or vice versa)?
