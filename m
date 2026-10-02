From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.68 -> 2.4.69
Date: Fri, 02 Oct 2026 00:28:14 +0000
Message-ID: <569246.c5943280437@nixpkgs.nixlore.dev>
In-Reply-To: <569246@nixpkgs.nixlore.dev>
References: <569246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569246#issuecomment-5943280437
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

need to fix [the php test that this pkg steals](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/nixos/tests/php/httpd.nix) at some point, which was failing before too due to os path weirdness, but the others pass.

@ofborg test acme-integration cross php proxy
