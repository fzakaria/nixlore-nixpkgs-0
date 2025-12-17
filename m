From: "max-privatevoid" <max-privatevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glycin: make /usr optional
Date: Wed, 17 Dec 2025 11:50:45 +0000
Message-ID: <469403.c3664992349@nixpkgs.nixlore.dev>
In-Reply-To: <469403@nixpkgs.nixlore.dev>
References: <469403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469403#issuecomment-3664992349
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a compatibility hack that we shouldn't have, much like we deliberately don't have a working /lib64/ld-linux-x86-64.so.2. I don't think any software should rely on the implicit existence of /usr/bin/env. For glycin in particular, this path is entirely useless anyway.
