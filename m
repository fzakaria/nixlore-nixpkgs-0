From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: add compat for IP SANs to minica fallback
Date: Tue, 17 Feb 2026 01:00:53 +0000
Message-ID: <479212.c3911266458@nixpkgs.nixlore.dev>
In-Reply-To: <479212@nixpkgs.nixlore.dev>
References: <479212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479212#issuecomment-3911266458
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now we're only passing the CSR to lego. We're never passing it to minica.

We could parse the SANs from the CSR and call minica with those, but I think that would be an unrelated change ("nixos/acme: add self-signed fallback with csr").
