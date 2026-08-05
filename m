From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add locations.<name>.useGrpcErrorPages option
Date: Wed, 05 Aug 2026 18:56:47 +0000
Message-ID: <549553.c5196047546@nixpkgs.nixlore.dev>
In-Reply-To: <549553@nixpkgs.nixlore.dev>
References: <549553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549553#issuecomment-5196047546
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a VM test, testing the locations work as expected, and that they don't interfere with other location blocks where we don't want to enable gRPC error pages.
