From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: make array-bounds non-fatal for gcc 16
Date: Wed, 05 Aug 2026 22:42:48 +0000
Message-ID: <548281.c5198227329@nixpkgs.nixlore.dev>
In-Reply-To: <548281@nixpkgs.nixlore.dev>
References: <548281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548281#issuecomment-5198227329
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream agrees it's a false positive: https://github.com/WebAssembly/binaryen/issues/8950#issuecomment-5195470899. ill submit a pr there to ignore the error in specific places, but i think this is fine for here in the interim.
