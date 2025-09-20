From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] curl: enable HTTP/3 support by default
Date: Sat, 20 Sep 2025 08:16:27 +0000
Message-ID: <435914.c3314761426@nixpkgs.nixlore.dev>
In-Reply-To: <435914@nixpkgs.nixlore.dev>
References: <435914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435914#issuecomment-3314761426
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Samba already builds against GnuTLS, so it would probably use `ngtcp2-gnutls`, in which case it doesn't matter at all what TLS library the main `ngtcp2` package uses. I do not know about the kernel module, but would be very surprised if it depended at all on the ngtcp2 userspace library. Indeed I should have been clearer in the previous comment about the experimental status, however it is not so clear to me what to make of that given that curl (the only user of the `ngtcp2` package) documents building ngtcp2 against OpenSSL without this disclaimer.
