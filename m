From: "1randomguy" <1randomguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ddclient: remove 'password=' from secretsFile placeholder
Date: Mon, 16 Feb 2026 11:33:01 +0000
Message-ID: <486850.c3907975696@nixpkgs.nixlore.dev>
In-Reply-To: <486850@nixpkgs.nixlore.dev>
References: <486850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486850#issuecomment-3907975696
X-GitHub-Login: 1randomguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that was exactly the intended purpose of the secretsFile option. Adding `password=` to the placeholder in #468051 gave it the same behavior as passwordFile, making it useless.

Please quickly merge this revert @bjornfor.
