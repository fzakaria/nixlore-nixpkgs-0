From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: avoid duplicate X-Robots-Tag header, remove option nginx.recommendedHttpHeaders
Date: Tue, 07 Oct 2025 11:59:17 +0000
Message-ID: <449186.c3376563852@nixpkgs.nixlore.dev>
In-Reply-To: <449186@nixpkgs.nixlore.dev>
References: <449186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449186#issuecomment-3376563852
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would do it the other way around and not set the header in nginx, if it is already set by Nextcloud itself.

Does Nextcloud always set the header or is it only set by some Nextcloud apps?
