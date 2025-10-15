From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphone: Can't verify certificate.
Date: Wed, 15 Oct 2025 19:24:42 +0000
Message-ID: <452331.c3407946505@nixpkgs.nixlore.dev>
In-Reply-To: <452331@nixpkgs.nixlore.dev>
References: <452331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452331#issuecomment-3407946505
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error itself originates in openssl, I was able to surmise that much. But the exact reason eludes me. Root certificates should be installed (symlinked) in `/etc/ssl/certs` in standard NixOS installations, which afaik is the same for non-nix as well, so I don't think that should be it?

Regardless, mbedtls seems to be BC's first choice anyway, so I think it's probably wise to prefer it over openssl.
