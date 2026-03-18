From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pocket-id: fix force close on shutdown
Date: Wed, 18 Mar 2026 14:15:23 +0000
Message-ID: <500997.c4082900934@nixpkgs.nixlore.dev>
In-Reply-To: <500997@nixpkgs.nixlore.dev>
References: <500997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500997#issuecomment-4082900934
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since the module in `nixos-25.11` is using `ExecStart = getExe pocket-id`, I won't backport this pr .

https://github.com/NixOS/nixpkgs/blob/826430a188181a750ffa5948daff334039c5d741/nixos/modules/services/security/pocket-id.nix#L166
