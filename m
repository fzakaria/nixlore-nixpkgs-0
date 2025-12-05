From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zscaler-cacert: init at 2025-02-02
Date: Fri, 05 Dec 2025 14:38:13 +0000
Message-ID: <468122.c3617188885@nixpkgs.nixlore.dev>
In-Reply-To: <468122@nixpkgs.nixlore.dev>
References: <468122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468122#issuecomment-3617188885
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package provides the certificate with correct contents during `nixpkgs-review` in `results/etc/ssl/certs/zscaler-ca.crt`.

It should therefore work with the option [security.pki.certificateFiles](https://search.nixos.org/options?channel=unstable&show=security.pki.certificateFiles&query=security.pki.certificateFiles).
