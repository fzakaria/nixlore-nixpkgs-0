From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: Rework TLS settings and simplify use of ACME certificates
Date: Tue, 10 Feb 2026 13:26:52 +0000
Message-ID: <445715.c3877601257@nixpkgs.nixlore.dev>
In-Reply-To: <445715@nixpkgs.nixlore.dev>
References: <445715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445715#issuecomment-3877601257
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should probably include some form of reload or restart of the murmur service. I don't think what the `after` or `wants` does is enough for that.
> 
> https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/acme/default.md#ensuring-dependencies-for-services-that-need-to-be-reloaded-when-a-certificate-changes-module-security-acme-reload-dependencies

I think this option is probably what we want. https://search.nixos.org/options?channel=unstable&show=security.acme.certs.%3Cname%3E.reloadServices&query=security.acme.certs.*.reload
