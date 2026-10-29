From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libressl: use the host CA bundle like openssl
Date: Thu, 29 Oct 2026 15:17:46 +0000
Message-ID: <576513.c6500660825@nixpkgs.nixlore.dev>
In-Reply-To: <576513@nixpkgs.nixlore.dev>
References: <576513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576513#issuecomment-6500660825
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed libressl isn't patched to support NIX_SSL_CERT_FILE / SSL_CERT_FILE yet, which is the fallback that we need for the sandbox scenario. This is what Nix relies on if for example we want to use openssl to fetch from the FODs.
