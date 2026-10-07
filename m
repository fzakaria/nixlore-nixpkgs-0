From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxModules.vts: build dynamic
Date: Wed, 07 Oct 2026 19:16:19 +0000
Message-ID: <567665.c6045049478@nixpkgs.nixlore.dev>
In-Reply-To: <567665@nixpkgs.nixlore.dev>
References: <567665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567665#issuecomment-6045049478
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK it would be possible to load dynamic modules into nginx without recompiling it. We could start actually buildling module derviations to `.so` to just issue `load_module` directives in the config ... however with the current `postInstall` construct we don't have any benefit from dynamic modules... this is nothing against this PR in itself
