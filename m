From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libffi-wasm: init at 20260905
Date: Mon, 05 Oct 2026 19:36:56 +0000
Message-ID: <561449.c6001660134@nixpkgs.nixlore.dev>
In-Reply-To: <561449@nixpkgs.nixlore.dev>
References: <561449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561449#issuecomment-6001660134
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like putting this into the canonical wasi32 cross system since this GHC stuff is non standard and weird. It's only intended to work (and importantly tested) with GHC's wasm backend which uses a fork of wasi-sdk (which we don't) and requires a fork of LLVM (which we also don't have) since GHC's assumptions about memory have to be accomodated. (At least this is my understanding of everything relevant.)
