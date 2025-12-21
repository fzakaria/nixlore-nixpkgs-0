From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/vaultwarden: enable TLS
Date: Sun, 21 Dec 2025 13:00:39 +0000
Message-ID: <472563.c3678775864@nixpkgs.nixlore.dev>
In-Reply-To: <472563@nixpkgs.nixlore.dev>
References: <472563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472563#issuecomment-3678775864
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There currently isn't a very clear guidance whether `nixosTests.xxx` or `nixos/tests` is better. People use both. But IMO `nixosTests.xxx` is actually right, as the nixos test is a derivation, and the modules are not. At least for ofborg this makes a difference. cc #387072
