From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: deprecate legacy runtime directory
Date: Sat, 29 Nov 2025 07:49:58 +0000
Message-ID: <457055.c3591288490@nixpkgs.nixlore.dev>
In-Reply-To: <457055@nixpkgs.nixlore.dev>
References: <457055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457055#issuecomment-3591288490
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just upgraded to the 25.11 preview, and ran into a bunch of failed assertions like
```
Failed assertions:
       - use the prefix "/run/anubis/anubis-<name>/" in services.anubis.instances.<name>.BIND and services.anubis.instances.<name>.METRICS_BIND
```
until i manually changed BIND/METRICS_BIND for all instances. i didn't manually specify these values before, so changing the default would help a lot.
would be great if people upgrading in the coming days wouldn't run into this.
