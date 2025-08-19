From: "alekseysidorov" <alekseysidorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: fix cross-compilation by using host python
Date: Tue, 19 Aug 2025 18:33:20 +0000
Message-ID: <431462.c3201779771@nixpkgs.nixlore.dev>
In-Reply-To: <431462@nixpkgs.nixlore.dev>
References: <431462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431462#issuecomment-3201779771
X-GitHub-Login: alekseysidorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost, I suppose we can just move python3 to `nativeBuildInputs` as is, without `pkgsBuildHost`. 

I can try to do this, but this fix is still reasonable.
