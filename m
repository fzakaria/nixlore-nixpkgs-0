From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: fix build version and commit info
Date: Mon, 11 Aug 2025 17:49:43 +0000
Message-ID: <432881.c3176109958@nixpkgs.nixlore.dev>
In-Reply-To: <432881@nixpkgs.nixlore.dev>
References: <432881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432881#issuecomment-3176109958
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually surprised for eval CI to break, while `nix-build . -A llama-cpp` worked locally. Guess `nix-build` is not as strict.
