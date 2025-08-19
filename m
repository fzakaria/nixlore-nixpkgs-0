From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: fix wasm --no-modules build failure
Date: Tue, 19 Aug 2025 02:43:56 +0000
Message-ID: <434890.c3199024325@nixpkgs.nixlore.dev>
In-Reply-To: <434890@nixpkgs.nixlore.dev>
References: <434890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434890#issuecomment-3199024325
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if there is a better way to set the stdenv for the preBuild script so it uses llvm/clang but this works for now
