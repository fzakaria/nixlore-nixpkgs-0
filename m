From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: remove deprecated vhost option enableSSL
Date: Thu, 23 Oct 2025 18:53:43 +0000
Message-ID: <446053.c3438627675@nixpkgs.nixlore.dev>
In-Reply-To: <446053@nixpkgs.nixlore.dev>
References: <446053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446053#issuecomment-3438627675
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkRemovedOptionModule` doesn't support `types.attrsOf types.submodule `. We _could_ manually define the assertion within `vhost-options.nix`, but I don't see much benefit as it already throws a warning for 8 years. Tho, I am not against doing that, if this seems to be what people want.
