From: "Tom94" <Tom94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tev: unvendor brotli
Date: Tue, 03 Nov 2026 13:11:10 +0000
Message-ID: <582642.c6604720229@nixpkgs.nixlore.dev>
In-Reply-To: <582642@nixpkgs.nixlore.dev>
References: <582642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582642#issuecomment-6604720229
X-GitHub-Login: Tom94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, tev explicitly tries to vendor as many dependencies as possible / build as statically as possible which this change goes against. Would prefer it stays as-is and brotli gets updated in tev's git submodules instead.
