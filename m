From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] objfw: 1.3.2 -> 1.4.1; add an option for ssl support; enable darwin
Date: Mon, 15 Sep 2025 21:53:31 +0000
Message-ID: <441043.c3294081884@nixpkgs.nixlore.dev>
In-Reply-To: <441043@nixpkgs.nixlore.dev>
References: <441043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441043#issuecomment-3294081884
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error on darwin:
```
objfw-aarch64-darwin> /nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash: line 2: /usr/bin/libtool: Operation not permitted
objfw-aarch64-darwin> Failed to link exceptions.lib.a!
```
