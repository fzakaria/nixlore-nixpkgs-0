From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add enableFIPS feature
Date: Sun, 21 Jun 2026 12:05:59 +0000
Message-ID: <453273.c4761889282@nixpkgs.nixlore.dev>
In-Reply-To: <453273@nixpkgs.nixlore.dev>
References: <453273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453273#issuecomment-4761889282
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess it's up to the operator to backport security patches.

That doesn't sound right.

Nixpkgs-provided packages are expected to include security patches. Insecure pavkages will be marked insecure and eventually removed.

If we would like to add OpenSSL 3.1.2 to Nixpkgs, its maintainers and maintainer teams will be in charge of applying the security patches.
