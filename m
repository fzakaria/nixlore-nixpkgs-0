From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: 0.16.0 -> 0.17.0
Date: Mon, 28 Jul 2025 12:46:23 +0000
Message-ID: <429008.c3127074069@nixpkgs.nixlore.dev>
In-Reply-To: <429008@nixpkgs.nixlore.dev>
References: <429008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429008#issuecomment-3127074069
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to fix vek (removing repr_simd) and update the code for others unstable features that changed or were removed/stabilised. Guess what now? The code is crashing rustc, the error seems to be: https://github.com/rust-lang/rust/issues/135720
