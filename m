From: "thomwiggers" <thomwiggers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inventory of Crypto libraries
Date: Thu, 10 Dec 2026 08:23:06 +0000
Message-ID: <598096.c7579869267@nixpkgs.nixlore.dev>
In-Reply-To: <598096@nixpkgs.nixlore.dev>
References: <598096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598096#issuecomment-7579869267
X-GitHub-Login: thomwiggers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (interestingly they're also making an effort to _block_ PQ X.509 certificates via CT log restrictions, on top of requiring MTCs, but not relevant here)

CT logs won't support PQ certificates (accepting PQ certs will make them fall over). This means that the only sustainable route to a PQ WebPKI with transparency means that we need to do MTCs.
