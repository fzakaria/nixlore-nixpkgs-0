From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nginx: `recommendedTlsSettings` makes `nginx` failed to start when `openssl` was overriden by `libressl`
Date: Sun, 07 Dec 2025 17:55:53 +0000
Message-ID: <468731.c3622684812@nixpkgs.nixlore.dev>
In-Reply-To: <468731@nixpkgs.nixlore.dev>
References: <468731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468731#issuecomment-3622684812
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nginx with libressl is nothing we test for in nixpkgs, so I suggest removing that override. The wiki is not an authoritative source for our support matrix.
