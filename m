From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: fix ReadWritePaths for acme-${domain}.service
Date: Mon, 22 Dec 2025 08:03:43 +0000
Message-ID: <473073.c3680933761@nixpkgs.nixlore.dev>
In-Reply-To: <473073@nixpkgs.nixlore.dev>
References: <473073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473073#issuecomment-3680933761
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A test fails, and I don't understand why:

> $ nix-build -A nixosTests.acme.httpd
> [...]
> acme-order-renew-proxied.example.test.service: Failed to set up mount namespacing: /run/acme: No such file or directory
