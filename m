From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: Use security.pki.caBundle to automatically accept self-signed certificates
Date: Fri, 24 Jul 2026 14:41:18 +0000
Message-ID: <541608.c5071083216@nixpkgs.nixlore.dev>
In-Reply-To: <541608@nixpkgs.nixlore.dev>
References: <541608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541608#issuecomment-5071083216
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't the use of `lib.mkDefault` make more sense here?
