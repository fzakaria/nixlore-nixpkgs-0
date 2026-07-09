From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: Fix building with Lua
Date: Thu, 09 Jul 2026 11:53:05 +0000
Message-ID: <539913.c4924757440@nixpkgs.nixlore.dev>
In-Reply-To: <539913@nixpkgs.nixlore.dev>
References: <539913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539913#issuecomment-4924757440
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's odd… for me it's:
```
$ git rev-parse HEAD
46911f50942dac5efbd0b3c9e8d0c96e60646888
$ NIX_PATH= nix-build --expr '(import ./. {}).dovecot_2_4.override { withLua = true; }'
/nix/store/by11pjips5yhfvf8z0na68w1xlr5il2q-dovecot-2.4.4
$ NIX_PATH= nix-build --expr '(import ./. {}).dovecot_2_4'
/nix/store/90c98slygdspi2rz3jbya6hlkxwqbpdz-dovecot-2.4.4
```
